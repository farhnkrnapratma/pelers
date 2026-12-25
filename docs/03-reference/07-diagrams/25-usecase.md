# Use case diagram

Actors and the use cases they take part in.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
usecase-beta
direction LR
actor Author
actor Reader
systemBoundary "Blog"
  Write("Write post")
  Read("Read post")
end
Author --> Write
Reader --> Read
```

Rendered with `render(source)`, the result reports:

```text
type: usecase
mermaidType: usecase
width: 318
height: 230
```

| | |
| --- | --- |
| Header | `usecase-beta` |
| `type` in the result | `usecase` |
| Cargo feature | `usecase` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/usecase.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- A use case is declared by its id, optionally with a label: `Write("Write post")`, `Report[Generate report]` or a quoted name. `systemBoundary "…" … end` draws the system box.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Agent flow](24-agentflow.md) · Next: [Railroad diagram](26-railroad.md)
