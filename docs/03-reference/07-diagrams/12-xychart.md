# XY chart

Bar and line series on x and y axes.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
xychart
  title "Downloads"
  x-axis [Jan, Feb, Mar, Apr]
  y-axis "Thousands" 0 --> 50
  bar [12, 18, 30, 42]
  line [12, 18, 30, 42]
```

Rendered with `render(source)`, the result reports:

```text
type: xychart
mermaidType: xychart
width: 700
height: 500
```

| | |
| --- | --- |
| Header | `xychart`, `xychart-beta` |
| `type` in the result | `xychart` |
| Cargo feature | `xychart` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/xyChart.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Tick values are rounded to 15 significant digits, so labels such as `0.30000000000000004` read `0.3`.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [User journey](11-journey.md) · Next: [Quadrant chart](13-quadrant-chart.md)
