# Event modeling

An event model: timeframes (`tf`) of screens, commands and events in order.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
eventmodeling

tf 01 ui Editor
tf 02 cmd SavePost
tf 03 evt PostSaved
```

Rendered with `render(source)`, the result reports:

```text
type: eventmodeling
mermaidType: eventmodeling
width: 385
height: 227
```

| | |
| --- | --- |
| Header | `eventmodeling` |
| `type` in the result | `eventmodeling` |
| Cargo feature | `eventmodeling` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/eventmodeling.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Ishikawa diagram](32-ishikawa.md) · Next: [Explanation](../../04-explanation/README.md)
