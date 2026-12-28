# Component Patterns

All components are styled in [axpo-base.css](../assets/css/axpo-base.css) with the `.ax-` prefix. Use the markup below verbatim; extend with modifiers rather than new colours.

## Page skeleton

Start from [page-template.html](../assets/templates/page-template.html). Required regions, in order:

1. `.ax-skip-link` → `#main`
2. `<header class="ax-header">` with logo + `<nav class="ax-nav" aria-label="Primary">`
3. Optional `<hr class="ax-gradient-bar" aria-hidden="true">` (brand signature)
4. `<main id="main">` containing `<section class="ax-section">` blocks, each with an `aria-labelledby` heading
5. `<footer class="ax-footer">` with white logo

## Catalogue

| Component | Classes | Notes |
|-----------|---------|-------|
| Container | `.ax-container` | Max 1200px, side padding 24px |
| Section | `.ax-section`, `--muted` | Alternate plain / muted for rhythm |
| Responsive grid | `.ax-grid` | Auto-fit, min 280px columns |
| Hero | `.ax-hero` | Blue-900 + soft gradient + scrim; white text; max one per page |
| Button | `.ax-btn` + `--primary` / `--accent` / `--secondary` / `--ghost-inverse` | Min 44px target; one primary per view |
| Card | `.ax-card`, `--accent`, `__title`, `__meta` | Accent = red top border |
| KPI tile | `.ax-kpi`, `__label`, `__value`, `__delta--up/down` | Tabular numbers; delta needs ▲/▼ glyph + text |
| Badge | `.ax-badge`, `--accent` / `--success` / `--neutral` | Status labels |
| Alert | `.ax-alert`, `--success` / `--danger` / `--warning` | Add `role="status"` or `role="alert"` when dynamic |
| Table | `.ax-table-wrap` > `.ax-table`, `td.num` | Always `<caption>` and `scope` on `<th>` |
| Form field | `.ax-field` > `.ax-label` + `.ax-input` + `.ax-hint` / `.ax-error` | Link hints with `aria-describedby`; errors set `aria-invalid="true"` |
| Gradient bar | `.ax-gradient-bar` | Decorative 4px divider |

## Button choice

| Intent | Class | Colours |
|--------|-------|---------|
| Main action on light bg | `--primary` | Blue-700 bg / white text (10.55:1) |
| Attention / marketing CTA | `--accent` | Red-500 bg / Grey-900 text |
| Secondary action | `--secondary` | Blue-700 outline |
| Action on hero / dark bg | `--ghost-inverse` | White outline |

## Snippets

### Alert with live region
```html
<div class="ax-alert ax-alert--danger" role="alert">
  <strong>Error:</strong> The file could not be uploaded.
</div>
```

### Form field with error
```html
<div class="ax-field">
  <label class="ax-label" for="amount">Amount (CHF)</label>
  <input class="ax-input" id="amount" name="amount" inputmode="decimal"
         aria-invalid="true" aria-describedby="amount-error">
  <span class="ax-error" id="amount-error">Enter a positive number.</span>
</div>
```

### Calendar / event list item
```html
<article class="ax-card">
  <p class="ax-card__meta"><time datetime="2026-11-17">17 Nov 2026</time> · Zurich</p>
  <h3 class="ax-card__title">Event title</h3>
  <span class="ax-badge">Corporate</span>
</article>
```

### Chart colours (any library)
```js
const css = getComputedStyle(document.documentElement);
const palette = [1,2,3,4,5,6].map(i => css.getPropertyValue(`--chart-${i}`).trim());
```

## Extending

- New component? Compose existing tokens (`--space-*`, `--radius-*`, semantic `--color-*`). Name it `.ax-<block>__<element>--<modifier>` (BEM).
- Need a dark section? Use `background: var(--axpo-blue-900); color: var(--color-text-inverse);` and the white logo.
- Frameworks (React, Blazor, Power Apps code components): import the two CSS files globally and map classes 1:1; do not port values into JS objects.
