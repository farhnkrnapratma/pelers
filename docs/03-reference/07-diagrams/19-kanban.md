# Kanban board

Columns of cards.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
kanban
  todo[To do]
    docs[Write the guide]
  doing[In progress]
    perf[Profile the renderer]@{ priority: 'High' }
  done[Done]
    rel[Release alpha]
```

Rendered with `render(source)`, the result reports:

```text
type: kanban
mermaidType: kanban
width: 640
height: 105
```

| | |
| --- | --- |
| Header | `kanban` |
| `type` in the result | `kanban` |
| Cargo feature | `kanban` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/kanban.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Packet diagram](18-packet.md) · Next: [Architecture diagram](20-architecture.md)
