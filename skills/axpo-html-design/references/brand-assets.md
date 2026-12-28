# Axpo Logo, X Symbol & Gradient Assets

All files are official RGB/digital exports, stored in `assets/`.

## Inventory

| Asset | Path | Format | Use on |
|-------|------|--------|--------|
| Logo, gradient X + grey wordmark | `assets/logo/Axpo-Logo_RGB_Gradient.svg` | SVG 805×300 | White / light backgrounds (default) |
| | `assets/logo/Axpo-Logo_RGB_Gradient.png` | PNG | Email, Office, where SVG unsupported |
| | `assets/logo/Axpo-Logo_RGB_Gradient.jpg` | JPG | Last resort (no transparency) |
| Logo, solid white | `assets/logo/Axpo-Logo_RGB_Solid_White.svg` / `.png` | SVG / PNG | Dark backgrounds, Blue-900, Grey-900, over the gradient |
| X symbol, gradient | `assets/x-symbol/Axpo-X_RGB_Gradient.svg` / `.png` / `.jpg` | | Favicon, app icon, avatar, decorative motif |
| X symbol, solid white | `assets/x-symbol/Axpo-X_RGB_Solid_White.svg` / `.png` | | Over dark or gradient surfaces |
| Vibrant Energy gradient | `assets/gradient/Axpo_Vibrant-Energy-Gradient_square_RGB.svg` / `.jpg` | 1080×1080 | Hero/banner backgrounds, social tiles |

Logo aspect ratio: **805 : 300 ≈ 2.68 : 1**. Always set both `width` and `height` attributes (or `height` + `width:auto`) to prevent layout shift.

## Selection rules

| Background | Logo | X symbol |
|-----------|------|----------|
| White, Grey-50, Blue-50, Red-50 | Gradient | Gradient |
| Blue-700…900, Grey-700…900 | Solid white | Solid white or Gradient |
| Vibrant gradient / photo | Solid white | Solid white |
| Axpo Red-500 | Solid white (large sizes only) | Solid white |

## Do / Don't

- **Do** use the SVG on the web; it is crisp and small (≈4 KB).
- **Do** give the logo clear space of at least the height of the "o" bowl on all sides (≈ 0.5 × logo height). *This is a pragmatic default — confirm with the official brand guide if available.*
- **Do** use a minimum on-screen logo height of 24px (X symbol: 16px).
- **Don't** recolour, stretch, rotate, add shadows/outlines, or place the gradient logo on the gradient background.
- **Don't** recreate the logo in CSS or type it as text; always reference the file.
- **Don't** inline-edit the SVG paths. Inlining the whole SVG unchanged is fine.
- **Alt text**: `alt="Axpo"` when it is the brand mark; if it links home, put the purpose on the link (`aria-label="Axpo home"`). Decorative X motifs: `alt=""` + `aria-hidden="true"`.

## Embedding patterns

```html
<!-- Header logo linking home -->
<a href="/" aria-label="Axpo home">
  <img src="assets/img/Axpo-Logo_RGB_Gradient.svg" alt="Axpo" width="86" height="32">
</a>

<!-- Favicon -->
<link rel="icon" type="image/svg+xml" href="assets/img/Axpo-X_RGB_Gradient.svg">
<link rel="alternate icon" type="image/png" href="assets/img/Axpo-X_RGB_Gradient.png">

<!-- Hero with official gradient image (heavier, ~800 KB SVG / 1.7 MB JPG) -->
<section class="ax-hero" style="background-image:url('assets/img/Axpo_Vibrant-Energy-Gradient_square_RGB.jpg');background-size:cover">
```

Prefer the CSS gradient token (`var(--axpo-gradient)`) over the raster for performance; use the image only where pixel-identical output is required (e.g., social tiles, print).

## Copying into a project

Copy the files you need into the project's static folder (convention: `assets/img/`). Do not hot-link to the skill folder — it is on the author's machine only.
