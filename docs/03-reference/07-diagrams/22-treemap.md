# Treemap

Nested rectangles sized by value, structured by indentation.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
treemap-beta
"Docs"
  "Guides": 12
  "Reference": 8
"Code"
  "Rust": 30
  "TypeScript": 6
```

Rendered with `render(source)`, the result reports:

```text
type: treemap
mermaidType: treemap
width: 656
height: 416
```

| | |
| --- | --- |
| Header | `treemap`, `treemap-beta` |
| `type` in the result | `treemap` |
| Cargo feature | `treemap` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/treemap.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Radar chart](21-radar.md) · Next: [Info](23-info.md)
