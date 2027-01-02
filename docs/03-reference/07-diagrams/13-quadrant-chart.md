# Quadrant chart

Points placed in four quadrants by two values between 0 and 1.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
quadrantChart
  title Effort and impact
  x-axis Low effort --> High effort
  y-axis Low impact --> High impact
  quadrant-1 Plan
  quadrant-2 Do first
  quadrant-3 Skip
  quadrant-4 Delegate
  Docs: [0.3, 0.8]
  Rewrite: [0.9, 0.6]
```

Rendered with `render(source)`, the result reports:

```text
type: quadrantChart
mermaidType: quadrantChart
width: 500
height: 500
```

| | |
| --- | --- |
| Header | `quadrantChart` |
| `type` in the result | `quadrantChart` |
| Cargo feature | `quadrant` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/quadrantChart.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [XY chart](12-xychart.md) · Next: [Requirement diagram](14-requirement.md)
