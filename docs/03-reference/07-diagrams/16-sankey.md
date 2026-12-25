# Sankey diagram

Flows between nodes, with widths proportional to their values. The data is CSV: source, target, value.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
sankey

Visitors,Docs,60
Visitors,Blog,40
Docs,Install,35
Docs,Leave,25
```

Rendered with `render(source)`, the result reports:

```text
type: sankey
mermaidType: sankey
width: 616
height: 416
```

| | |
| --- | --- |
| Header | `sankey`, `sankey-beta` |
| `type` in the result | `sankey` |
| Cargo feature | `sankey` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/sankey.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [C4 diagram](15-c4.md) · Next: [Block diagram](17-block.md)
