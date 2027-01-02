# Packet diagram

The fields of a network packet or binary format, by bit range.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
packet
  title Header
  0-15: "Source port"
  16-31: "Destination port"
  32-63: "Sequence number"
```

Rendered with `render(source)`, the result reports:

```text
type: packet
mermaidType: packet
width: 1035
height: 149
```

| | |
| --- | --- |
| Header | `packet`, `packet-beta` |
| `type` in the result | `packet` |
| Cargo feature | `packet` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/packet.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Block diagram](17-block.md) · Next: [Kanban board](19-kanban.md)
