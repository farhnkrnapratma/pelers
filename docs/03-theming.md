# Theming

The SVG reads its colours from CSS variables and falls back to a light theme. Set them on the page or on a container:

```css
.diagram {
  --pelers-bg: #0d1117;
  --pelers-fg: #e6edf3;
  --pelers-line: #8b949e;
  --pelers-accent: #58a6ff;
}
```

The variables are `--pelers-bg`, `--pelers-fg`, `--pelers-muted`, `--pelers-line`, `--pelers-surface`, `--pelers-surface-alt`, `--pelers-border`, `--pelers-accent`, `--pelers-critical`, `--pelers-series-1` to `--pelers-series-8`, `--pelers-font`, `--pelers-font-mono` and `--pelers-radius`.
