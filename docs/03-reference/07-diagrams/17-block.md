# Block diagram

Blocks placed on a grid of columns, with optional arrows.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
block
  columns 3
  input["Source"] space render["pelers"]
  input --> render
```

Rendered with `render(source)`, the result reports:

```text
type: block
mermaidType: block
width: 301
height: 64
```

| | |
| --- | --- |
| Header | `block`, `block-beta` |
| `type` in the result | `block` |
| Cargo feature | `block` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/block.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Sankey diagram](16-sankey.md) · Next: [Packet diagram](18-packet.md)
