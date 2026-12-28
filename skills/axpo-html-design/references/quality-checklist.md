# Quality Checklist — Accessibility, Security, Performance

Run through this before declaring a page done. Automated part: [validate-axpo-html.ps1](../scripts/validate-axpo-html.ps1).

## Accessibility (WCAG 2.2 AA)

- [ ] `<html lang="…">` set; one `<h1>`; headings do not skip levels
- [ ] Landmarks: `header`, `nav[aria-label]`, `main#main`, `footer`; skip link is first focusable element
- [ ] Text contrast ≥ 4.5:1 (large ≥ 3:1). Check against [brand-colours.md](./brand-colours.md); white text never on Red-500
- [ ] Text over the gradient/photos has a scrim (`.ax-hero::after`) — verify the bright yellow corner
- [ ] All `<img>` have `alt` (empty for decorative); SVG icons decorative → `aria-hidden="true"`
- [ ] Interactive targets ≥ 24×24px (buttons here are 44px)
- [ ] Visible `:focus-visible` outline not removed
- [ ] Forms: every input has `<label for>`; hints/errors via `aria-describedby`; `autocomplete` on personal data
- [ ] Tables: `<caption>`, `<th scope>`; numeric columns right-aligned
- [ ] Colour is never the only signal (deltas use ▲/▼ + text; status badges have words)
- [ ] `prefers-reduced-motion` respected (tokens set `--transition: 0ms`)
- [ ] Zoom to 200% / 320px width without horizontal scroll (except tables inside `.ax-table-wrap`)

## Security (OWASP)

- [ ] No inline event handlers (`onclick=` …) and no `javascript:` URLs — use `addEventListener`
- [ ] Never inject untrusted data with `innerHTML` / `outerHTML` / `document.write`; use `textContent` or DOM APIs
- [ ] External links with `target="_blank"` include `rel="noopener noreferrer"`
- [ ] Third-party scripts/styles pinned and loaded with `integrity` + `crossorigin` (SRI), or self-hosted
- [ ] Prefer a Content-Security-Policy (header or `<meta http-equiv>`), e.g. `default-src 'self'; img-src 'self' data:; style-src 'self'`
- [ ] No secrets, tokens, connection strings or internal URLs in HTML/JS
- [ ] Forms post over HTTPS only; no sensitive data in query strings
- [ ] `<iframe>` embeds use `sandbox` and `title`

## Performance

- [ ] SVG logos, not PNG/JPG, on the web
- [ ] CSS gradient token instead of the 1.7 MB gradient JPG unless pixel-exact output is required
- [ ] `width`/`height` on every image; `loading="lazy"` below the fold
- [ ] No unused framework CSS; tokens + base are < 15 KB
- [ ] Fonts: `font-display: swap` if a web font is added

## Brand conformance

- [ ] Only colours from `axpo-tokens.css` (validator flags off-palette hex)
- [ ] Logo variant matches background (see [brand-assets.md](./brand-assets.md)); not recoloured or stretched
- [ ] Red used as accent (~10%), Blue for structure/primary actions, neutrals dominate
- [ ] Max one hero and one gradient element per viewport
