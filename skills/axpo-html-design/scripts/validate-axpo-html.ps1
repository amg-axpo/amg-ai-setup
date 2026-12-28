<#
.SYNOPSIS
  Static checks for Axpo-branded HTML/CSS/JS: brand palette, accessibility basics, and common security issues.
.EXAMPLE
  pwsh ./validate-axpo-html.ps1 -Path ./site
.NOTES
  Exit code 1 if any ERROR is found. WARN items need manual review.
#>
param(
  [Parameter(Mandatory)][string]$Path
)

$palette = @(
  'FFEFF0','FFCDCF','FFB4B8','FF9297','FF7D83','FF5D64','E8555B','B54247','8C3337','6B272A',
  'ECECFA','C5C5F0','A9A9E9','8282DF','6A6AD9','4545CF','3F3FBC','313193','262672','1D1D57',
  'ECECEC','C3C3C3','A6A6A6','7D7D7D','646464','3D3D3D','383838','2B2B2B','222222','1A1A1A',
  'E6F3E6','B0D9B0','8AC68A','54AD54','339D33','008400','007800','005E00','004900','003700',
  'FFED57','FF3254','FF416A','D44181','8743AA','5744C4',
  'FFFFFF','000000','F7F7F7','8A6D00','FFFBE0'
)

$findings = [System.Collections.Generic.List[object]]::new()
function Add-Finding($level, $file, $line, $msg) {
  $findings.Add([pscustomobject]@{ Level = $level; File = (Split-Path $file -Leaf); Line = $line; Message = $msg })
}

$files = Get-ChildItem -Path $Path -Recurse -File -Include *.html, *.htm, *.css, *.js, *.jsx, *.tsx |
  Where-Object { $_.Name -ne 'axpo-tokens.css' -and $_.FullName -notmatch '[\\/]node_modules[\\/]' }

foreach ($f in $files) {
  $lines = @(Get-Content -LiteralPath $f.FullName)
  $text  = $lines -join "`n"
  $isHtml = $f.Extension -in '.html', '.htm'

  for ($i = 0; $i -lt $lines.Count; $i++) {
    $ln = $lines[$i]; $n = $i + 1

    foreach ($m in [regex]::Matches($ln, '#([0-9A-Fa-f]{6}|[0-9A-Fa-f]{3})\b')) {
      $hex = $m.Groups[1].Value.ToUpper()
      if ($hex.Length -eq 3) { $hex = -join ($hex.ToCharArray() | ForEach-Object { "$_$_" }) }
      if ($palette -notcontains $hex -and $ln -notmatch '&#') {
        Add-Finding 'WARN' $f.FullName $n "Off-palette colour #$hex - use a token from axpo-tokens.css"
      }
    }
    if ($ln -match '\son[a-z]+\s*=\s*["'']') { Add-Finding 'ERROR' $f.FullName $n 'Inline event handler - use addEventListener' }
    if ($ln -match 'javascript:')            { Add-Finding 'ERROR' $f.FullName $n 'javascript: URL' }
    if ($ln -match '\.(innerHTML|outerHTML)\s*[+]?=|document\.write\(|insertAdjacentHTML\(') {
      Add-Finding 'WARN' $f.FullName $n 'HTML injection sink - ensure data is trusted or use textContent'
    }
    if ($ln -match 'target\s*=\s*["'']_blank["'']' -and $ln -notmatch 'noopener') {
      Add-Finding 'ERROR' $f.FullName $n 'target=_blank without rel="noopener noreferrer"'
    }
    if ($ln -match 'outline\s*:\s*(none|0)\b') { Add-Finding 'WARN' $f.FullName $n 'Focus outline removed - keep a visible :focus-visible style' }
  }

  if ($isHtml) {
    if ($text -notmatch '<html[^>]*\slang\s*=') { Add-Finding 'ERROR' $f.FullName 1 'Missing <html lang>' }
    if ($text -notmatch '<meta[^>]+name\s*=\s*["'']viewport') { Add-Finding 'ERROR' $f.FullName 1 'Missing viewport meta' }
    if ($text -notmatch '<title>[^<]+</title>') { Add-Finding 'ERROR' $f.FullName 1 'Missing or empty <title>' }
    if ($text -notmatch '<main[\s>]') { Add-Finding 'WARN' $f.FullName 1 'No <main> landmark' }
    $h1 = ([regex]::Matches($text, '<h1[\s>]')).Count
    if ($h1 -ne 1) { Add-Finding 'WARN' $f.FullName 1 "Expected exactly one <h1>, found $h1" }

    foreach ($m in [regex]::Matches($text, '<img\b[^>]*>')) {
      $n = ($text.Substring(0, $m.Index) -split "`n").Count
      if ($m.Value -notmatch '\salt\s*=') { Add-Finding 'ERROR' $f.FullName $n '<img> without alt' }
      if ($m.Value -notmatch '\swidth\s*=' -or $m.Value -notmatch '\sheight\s*=') { Add-Finding 'WARN' $f.FullName $n '<img> without width/height (layout shift)' }
      if ($m.Value -match 'Logo_RGB_Gradient\.(png|jpg)') { Add-Finding 'WARN' $f.FullName $n 'Use the SVG logo on the web' }
    }
    foreach ($m in [regex]::Matches($text, '<input\b[^>]*\bid\s*=\s*["'']([^"'']+)["''][^>]*>')) {
      $id = [regex]::Escape($m.Groups[1].Value)
      if ($m.Value -match 'type\s*=\s*["''](hidden|submit|button)') { continue }
      if ($text -notmatch "<label[^>]+for\s*=\s*[""']$id[""']" -and $m.Value -notmatch 'aria-label') {
        $n = ($text.Substring(0, $m.Index) -split "`n").Count
        Add-Finding 'ERROR' $f.FullName $n "Input #$($m.Groups[1].Value) has no <label for>"
      }
    }
    foreach ($m in [regex]::Matches($text, '<script\b[^>]*\bsrc\s*=\s*["'']https?://[^>]*>')) {
      if ($m.Value -notmatch 'integrity\s*=') {
        $n = ($text.Substring(0, $m.Index) -split "`n").Count
        Add-Finding 'WARN' $f.FullName $n 'External script without SRI integrity attribute'
      }
    }
    foreach ($m in [regex]::Matches($text, '<table\b[\s\S]*?</table>')) {
      if ($m.Value -notmatch '<caption') {
        $n = ($text.Substring(0, $m.Index) -split "`n").Count
        Add-Finding 'WARN' $f.FullName $n '<table> without <caption>'
      }
    }
  }
}

if ($findings.Count -eq 0) {
  Write-Host "OK - $($files.Count) file(s) checked, no findings." -ForegroundColor Green
  exit 0
}
$findings | Sort-Object Level, File, Line | Format-Table -AutoSize
$errors = ($findings | Where-Object Level -eq 'ERROR').Count
Write-Host "$errors error(s), $($findings.Count - $errors) warning(s) in $($files.Count) file(s)."
if ($errors -gt 0) { exit 1 } else { exit 0 }
