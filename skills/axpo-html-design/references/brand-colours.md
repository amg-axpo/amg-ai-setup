# Axpo Brand Colours

Source: `Axpo_Colours_Brand_Supporting_RGB.ase` and `Tints and Shades Brand Colours.svg` (skill root).
CSS variables: [axpo-tokens.css](../assets/css/axpo-tokens.css).

## Families and base shades

| Family | Role | Base token | Hex |
|--------|------|-----------|-----|
| Axpo Red | Brand accent, energy, highlights | `--axpo-red-500` | `#FF5D64` |
| Axpo Blue | Brand primary dark, CTAs, headers | `--axpo-blue-700` | `#313193` |
| Axpo Grey | Text, neutrals, footer | `--axpo-grey-500` | `#3D3D3D` |
| Axpo Green | Supporting: success, positive deltas | `--axpo-green-500` | `#008400` |

Note the Blue base is **700**, not 500. The ASE file names the base `Axpo Blue`; the 500 step (`#4545CF`) is the bright blue end of the gradient.

## Full ramps with WCAG contrast

Ratios are WCAG 2.x contrast vs. white (`#FFFFFF`) and black (`#000000`).
AA normal text ≥ 4.5, AA large text (≥ 24px or ≥ 18.66px bold) / UI components ≥ 3.0.

### Axpo Red
| Step | Hex | vs white | vs black | Safe use |
|------|-----|---------:|---------:|----------|
| 50  | `#FFEFF0` | 1.11 | 18.86 | Tinted backgrounds |
| 100 | `#FFCDCF` | 1.41 | 14.89 | Backgrounds, chart fills |
| 200 | `#FFB4B8` | 1.68 | 12.47 | Backgrounds, chart fills |
| 300 | `#FF9297` | 2.14 |  9.81 | Chart series, dark text on top |
| 400 | `#FF7D83` | 2.47 |  8.51 | Hover for red buttons |
| **500** | `#FF5D64` | **3.00** | 7.00 | Accent bars, icons, large text, buttons with **dark** text |
| 600 | `#E8555B` | 3.57 |  5.88 | Large text / UI on white |
| 700 | `#B54247` | 5.48 |  3.84 | **Red body text on white**, error text |
| 800 | `#8C3337` | 7.94 |  2.64 | Text on light red bg |
| 900 | `#6B272A` | 10.78 | 1.95 | Text on light red bg |

### Axpo Blue
| Step | Hex | vs white | vs black | Safe use |
|------|-----|---------:|---------:|----------|
| 50  | `#ECECFA` | 1.17 | 17.95 | Table headers, info backgrounds |
| 100 | `#C5C5F0` | 1.66 | 12.62 | Backgrounds |
| 200 | `#A9A9E9` | 2.20 |  9.54 | Chart fills |
| 300 | `#8282DF` | 3.38 |  6.21 | Chart series, UI borders |
| 400 | `#6A6AD9` | 4.49 |  4.68 | Large text only (just below AA) |
| 500 | `#4545CF` | 6.99 |  3.01 | Links, focus rings, info |
| 600 | `#3F3FBC` | 7.93 |  2.65 | Link hover |
| **700** | `#313193` | **10.55** | 1.99 | Primary buttons (white text), headers |
| 800 | `#262672` | 13.10 |  1.60 | Primary hover |
| 900 | `#1D1D57` | 15.38 |  1.37 | Hero/dark backgrounds |

### Axpo Grey
| Step | Hex | vs white | Safe use |
|------|-----|---------:|----------|
| 50  | `#ECECEC` | 1.18 | Borders, dividers |
| 100 | `#C3C3C3` | 1.76 | Strong borders, text on dark |
| 200 | `#A6A6A6` | 2.43 | Disabled icons |
| 300 | `#7D7D7D` | 4.12 | Input borders (UI ≥ 3:1) — **not** body text |
| 400 | `#646464` | 5.92 | Muted / secondary text |
| **500** | `#3D3D3D` | **10.86** | Body text, logo wordmark colour |
| 600 | `#383838` | 11.73 | — |
| 700 | `#2B2B2B` | 14.16 | Text on light grey |
| 800 | `#222222` | 15.91 | — |
| 900 | `#1A1A1A` | 17.40 | Headings, footer background |

### Axpo Green
| Step | Hex | vs white | Safe use |
|------|-----|---------:|----------|
| 50  | `#E6F3E6` | 1.15 | Success backgrounds |
| 100–300 | `#B0D9B0` `#8AC68A` `#54AD54` | 1.57–2.81 | Chart fills only |
| 400 | `#339D33` | 3.49 | Icons, large text |
| **500** | `#008400` | **4.88** | Success text, positive deltas |
| 600 | `#007800` | 5.70 | — |
| 700 | `#005E00` | 8.07 | Text on green-50 |
| 800–900 | `#004900` `#003700` | 10.75–13.58 | — |

## Vibrant Energy gradient

Extracted from the official logo/X SVGs (`linearGradient id="Axpo_X_Gradient_RGB"`):

| Offset | Colour |
|-------:|--------|
| 0%  | `#FFED57` (yellow) |
| 13% | `#FF5D64` (Axpo Red) |
| 36% | `#FF3254` |
| 55% | `#FF416A` |
| 60% | `#D44181` |
| 70% | `#8743AA` |
| 77% | `#5744C4` |
| 81% | `#4545CF` (Blue-500) |

Direction: top-left → bottom-right (135deg). Tokens: `--axpo-gradient` (exact) and `--axpo-gradient-soft` (3-stop, for big surfaces).
Raster/vector backdrop: `assets/gradient/Axpo_Vibrant-Energy-Gradient_square_RGB.{svg,jpg}`.

## Usage rules

1. **Hierarchy**: white/grey surfaces dominate (~70%), Blue for structure and primary actions (~20%), Red as accent (~10%). The gradient is a signature, not a background for every block.
2. **Never put white body text on Axpo Red-500** (3.0:1). Use Grey-900 text on red, or white text on Blue-700.
3. **Red text** on white → Red-700. **Muted text** → Grey-400 minimum.
4. **Semantic colours**: success = Green-500, error = Red-700, info = Blue-500. Never rely on colour alone — pair with icon/text (▲/▼, "Error:").
5. **Warning/amber** has no brand ramp. The tokens define a minimal exception (`--color-warning: #8A6D00`); keep it to alerts only.
6. **Charts**: use `--chart-1..6` in order. Red vs Green must not be the only distinction (colour-blind safety) — add labels or patterns.
7. Do not invent new hex values. If a shade is missing, pick the nearest ramp step.
