# Architecture diagram

Services and groups joined by edges on their sides.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
architecture-beta
  group site(cloud)[Site]
  service web(server)[Web] in site
  service db(database)[Database] in site
  web:R --> L:db
```

Rendered with `render(source)`, the result reports:

```text
type: architecture
mermaidType: architecture
width: 214
height: 148
```

| | |
| --- | --- |
| Header | `architecture-beta` |
| `type` in the result | `architecture` |
| Cargo feature | `architecture` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/architecture.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Icons come from the built-in set or from the `icons` callback ([Render options](../02-render-options.md#callbacks)).

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Kanban board](19-kanban.md) · Next: [Radar chart](21-radar.md)
