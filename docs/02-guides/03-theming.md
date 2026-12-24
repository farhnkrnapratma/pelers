# Theming

Every SVG reads its colours, fonts and corner radius from CSS variables, with a light theme as the fallback. Set the variables on the page, on a container, or on the `svg.pelers` element itself; one SVG then follows light and dark mode without being rendered again.

```css
@media (prefers-color-scheme: dark) {
  .pelers {
    --pelers-bg: #0d1117;
    --pelers-fg: #e6edf3;
    --pelers-muted: #8b949e;
    --pelers-line: #8b949e;
    --pelers-surface: #161b22;
    --pelers-surface-alt: #21262d;
    --pelers-border: #30363d;
    --pelers-accent: #58a6ff;
  }
}
```

## Variables

| Variable | Default | Used for |
| --- | --- | --- |
| `--pelers-bg` | `#fff` | Background |
| `--pelers-fg` | `#1f1f1f` | Text |
| `--pelers-muted` | `#6e6e6e` | Secondary text |
| `--pelers-line` | `#1f1f1f` | Edges and arrows |
| `--pelers-surface` | `#f3f3f3` | Node fill |
| `--pelers-surface-alt` | `#e6e6e6` | Alternate fill, such as groups |
| `--pelers-border` | `#8a8a8a` | Node borders |
| `--pelers-accent` | `#5b7bd5` | Highlights |
| `--pelers-critical` | `#e45756` | Critical items, such as gantt `crit` tasks |
| `--pelers-series-1` to `--pelers-series-8` | `#4c78a8`, `#f58518`, `#54a24b`, `#e45756`, `#72b7b2`, `#eeca3b`, `#b279a2`, `#9d755d` | Data series in charts: pie slices, bars, lines, sets |
| `--pelers-fg-on-light`, `--pelers-fg-on-dark` | `#1f1f1f`, `#fff` | Text drawn on a light or a dark series colour |
| `--pelers-font` | `sans-serif` | Text font |
| `--pelers-font-mono` | `monospace` | Monospace text |
| `--pelers-radius` | `4px` | Corner radius |

`mount` adds a few for its own interface: `--pelers-error` (`#e45756`) for error messages, `--pelers-zoom-cursor`, and `--pelers-zoom-top`, `-right`, `-bottom` and `-left` for the zoom controls.

## Fonts

The variables change the font the SVG is drawn with, but the layout was measured with the `fontFamily` and `fontFamilyMono` render options. Pass the same font stack in both places, or labels may not fit their boxes ([Rendering](01-rendering.md#fonts-and-text-measurement)).

## Colours set in the diagram

A diagram's own styles (`style`, `classDef`, Mermaid `themeVariables` in its configuration) take precedence over the variables for the elements they name. A palette set in `themeVariables` becomes that diagram's `--pelers-series-*` values.

Both are checked before they reach the SVG: only presentation properties such as `fill`, `stroke` and `color` are kept, and values that could load or inject anything are dropped ([Untrusted input](05-untrusted-input.md#styles)).
