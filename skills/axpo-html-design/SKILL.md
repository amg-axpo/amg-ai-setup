---
name: axpo-html-design
description: 'Build Axpo-branded HTML/CSS web content: landing pages, internal portals, reports, dashboards, calendars, email-safe pages, and UI components using the official Axpo palette (Red, Blue, Grey, Green tints/shades), Vibrant Energy gradient, logo and X symbol. Use when creating, styling, reviewing, or fixing HTML pages, CSS themes, web components, React/Blazor/Power Apps code-component UI, or any "Axpo look and feel", "corporate design", "brand colours", "apply Axpo branding" request. Includes design tokens, base CSS, starter template, accessibility/security checklist, and a brand validator script.'
argument-hint: 'Describe the page or component (e.g., "event calendar landing page with KPI tiles")'
---

# Axpo HTML Design

Produces accessible, secure, on-brand HTML/CSS using official Axpo assets.

## When to Use
- Creating a new web page, microsite, portal, report or dashboard UI for Axpo
- Restyling existing HTML/CSS/React/Blazor markup to Axpo branding
- Reviewing a page for brand, accessibility (WCAG 2.2 AA) and OWASP front-end issues
- Picking logo variants, colours for charts, or button/CTA colours

## Resources

| Need | Load |
|------|------|
| Palette, contrast ratios, colour rules | [brand-colours.md](./references/brand-colours.md) |
| Logo / X symbol / gradient files and rules | [brand-assets.md](./references/brand-assets.md) |
| Component markup and class catalogue | [components.md](./references/components.md) |
| Pre-delivery checklist | [quality-checklist.md](./references/quality-checklist.md) |
| Design tokens (CSS variables) | [axpo-tokens.css](./assets/css/axpo-tokens.css) |
| Base + component styles | [axpo-base.css](./assets/css/axpo-base.css) |
| Starter page | [page-template.html](./assets/templates/page-template.html) |
| Validator | [validate-axpo-html.ps1](./scripts/validate-axpo-html.ps1) |

Source files (do not edit): `Axpo_Colours_Brand_Supporting_RGB.ase`, `Tints and Shades Brand Colours.svg`, and the official files in `assets/logo`, `assets/x-symbol`, `assets/gradient`.

## Non-negotiable Rules
1. **Tokens only** — every colour comes from `axpo-tokens.css` (`var(--…)`). No new hex values.
2. **Contrast** — white text never on Red-500 (3.0:1). Primary CTA = Blue-700 + white. Red text = Red-700.
3. **Logo** — official SVG files only, correct variant for the background, never recoloured/stretched/recreated.
4. **Semantic HTML** — landmarks, one `<h1>`, labelled form fields, captioned tables, skip link.
5. **Secure by default** — no inline handlers, no `innerHTML` with untrusted data, `rel="noopener noreferrer"` on `_blank`, SRI on CDN assets, no secrets in markup.
6. **Restraint** — neutrals dominate, Blue for structure, Red as accent, one gradient signature per viewport.

## Procedure

### 1. Clarify
Identify: page type, audience (internal/external), target stack (static HTML, React, Blazor, Power Apps, SharePoint), content sections, and whether a licensed Axpo web font is available (if yes, override `--font-sans`).

### 2. Scaffold
Copy into the target project (never hot-link the skill folder):
```
<project>/assets/css/axpo-tokens.css   ← ./assets/css/axpo-tokens.css
<project>/assets/css/axpo-base.css     ← ./assets/css/axpo-base.css
<project>/assets/img/<logo files used> ← ./assets/logo/*, ./assets/x-symbol/*
<project>/index.html                   ← ./assets/templates/page-template.html
```
Replace all `{{PLACEHOLDER}}` values. For frameworks, import both CSS files globally and keep `.ax-` class names.

### 3. Compose
Build sections from [components.md](./references/components.md). Load [brand-colours.md](./references/brand-colours.md) before choosing any colour, and [brand-assets.md](./references/brand-assets.md) before placing a logo or gradient. Add page-specific CSS in a separate file that only consumes tokens.

### 4. Validate
```powershell
pwsh -File "<skill>/scripts/validate-axpo-html.ps1" -Path "<project folder>"
```
Fix all ERROR rows; review WARN rows. Then walk the manual items in [quality-checklist.md](./references/quality-checklist.md) (keyboard pass, 200% zoom, gradient-text contrast). If a browser tool is available, open the page and screenshot desktop (1280px) and mobile (375px) widths.

### 5. Deliver
Summarise files created, tokens/components used, any deliberate brand exceptions (e.g. warning colour), and remaining manual checks.

## Known Gaps
- Corporate typeface is not included — fallback stack is Segoe UI/Arial.
- No official yellow/amber ramp — `--color-warning` is a documented exception.
- Clear-space and minimum-size rules are pragmatic defaults; confirm against the official Axpo brand guide when available.
