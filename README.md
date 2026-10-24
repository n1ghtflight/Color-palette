# Color Palettes

Three six-step UI palettes, each mapped to semantic tokens for **light** and **dark** mode.

| File | What it is |
| --- | --- |
| [`tokens/palettes.json`](tokens/palettes.json) | Raw scales + light/dark semantic tokens (import into Figma Tokens, Style Dictionary, JS, etc.) |
| [`css/palettes.css`](css/palettes.css) | Ready-to-use CSS custom properties |
| [`preview.html`](preview.html) | Open in a browser to try each palette in both modes |

## Palettes

### Emerald Depth — natural, calm, sophisticated

| 950 | 900 | 800 | 700 | 400 | 100 |
| --- | --- | --- | --- | --- | --- |
| `#051F20` | `#0B2B26` | `#163832` | `#235347` | `#8EB69B` | `#DAF1DE` |

### Mauve Dusk — warm, soft, elegant

| 950 | 900 | 800 | 700 | 400 | 100 |
| --- | --- | --- | --- | --- | --- |
| `#3E3239` | `#6B5560` | `#9E8189` | `#C7A9A3` | `#E8D2C4` | `#F7EFE7` |

### Midnight Slate — cool, focused, professional

| 950 | 900 | 800 | 700 | 400 | 100 |
| --- | --- | --- | --- | --- | --- |
| `#06141B` | `#11212D` | `#253745` | `#4A5C6A` | `#9BA8AB` | `#CCD0CF` |

## Semantic tokens

### Dark mode

| Token | Emerald | Mauve | Slate |
| --- | --- | --- | --- |
| `background` | `#051F20` | `#3E3239` | `#06141B` |
| `surface` | `#0B2B26` | `#6B5560` | `#11212D` |
| `surface-raised` | `#163832` | `#9E8189` | `#253745` |
| `border` | `#235347` | `#9E8189` | `#4A5C6A` |
| `text` | `#DAF1DE` | `#F7EFE7` | `#CCD0CF` |
| `text-muted` | `#8EB69B` | `#E8D2C4` | `#9BA8AB` |
| `accent` | `#8EB69B` | `#C7A9A3` | `#9BA8AB` |
| `accent-hover` | `#DAF1DE` | `#E8D2C4` | `#CCD0CF` |
| `on-accent` | `#051F20` | `#3E3239` | `#06141B` |

### Light mode

| Token | Emerald | Mauve | Slate |
| --- | --- | --- | --- |
| `background` | `#DAF1DE` | `#F7EFE7` | `#CCD0CF` |
| `surface` | `#FFFFFF` | `#FFFFFF` | `#FFFFFF` |
| `surface-raised` | `#DAF1DE` | `#E8D2C4` | `#CCD0CF` |
| `border` | `#8EB69B` | `#C7A9A3` | `#9BA8AB` |
| `text` | `#051F20` | `#3E3239` | `#06141B` |
| `text-muted` | `#163832` | `#6B5560` | `#253745` |
| `accent` | `#235347` | `#6B5560` | `#253745` |
| `accent-hover` | `#163832` | `#3E3239` | `#11212D` |
| `on-accent` | `#DAF1DE` | `#F7EFE7` | `#CCD0CF` |

Every `text`, `text-muted` and `on-accent` pairing meets **WCAG AA (≥ 4.5:1)** against
`background`, `surface` and `accent` respectively. Mauve's tighter value range is why its
dark-mode muted text on `surface` is the lowest pairing (4.67:1) — fine for body text, but
avoid placing small muted text on `surface-raised` in that mode.

## Usage (CSS)

```html
<link rel="stylesheet" href="css/palettes.css">
<html data-palette="emerald" data-theme="dark">  <!-- omit data-theme to follow the OS -->
```

```css
body   { background: var(--color-background); color: var(--color-text); }
.card  { background: var(--color-surface); border: 1px solid var(--color-border); }
.hint  { color: var(--color-text-muted); }
.btn   { background: var(--color-accent); color: var(--color-on-accent); }
.btn:hover { background: var(--color-accent-hover); }
```

The raw scale is also exposed per palette, e.g. `var(--color-emerald-700)`.
