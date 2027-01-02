# State diagram

States and the transitions between them.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Review: submit
  Review --> Published: approve
  Review --> Draft: reject
  Published --> [*]
```

Rendered with `render(source)`, the result reports:

```text
type: state
mermaidType: stateDiagram
width: 132
height: 406
```

| | |
| --- | --- |
| Header | `stateDiagram`, `stateDiagram-v2` |
| `type` in the result | `state` |
| Cargo feature | `state`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/stateDiagram.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Class diagram](03-class.md) · Next: [Entity relationship diagram](05-er.md)
