# Radar chart

Several series compared across shared axes.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
radar-beta
  axis s["Speed"], z["Size"], c["Coverage"]
  curve a["fast build"]{90, 40, 100}
  curve b["small build"]{70, 70, 100}
  max 100
  min 0
```

Rendered with `render(source)`, the result reports:

```text
type: radar
mermaidType: radar
width: 516
height: 387
```

| | |
| --- | --- |
| Header | `radar-beta` |
| `type` in the result | `radar` |
| Cargo feature | `radar` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/radar.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Architecture diagram](20-architecture.md) · Next: [Treemap](22-treemap.md)
