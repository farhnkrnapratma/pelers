# Git graph

Commits, branches and merges.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
gitGraph
  commit
  branch feature
  checkout feature
  commit
  checkout main
  merge feature
  commit tag: "v1.0"
```

Rendered with `render(source)`, the result reports:

```text
type: gitGraph
mermaidType: gitGraph
width: 248
height: 192
```

| | |
| --- | --- |
| Header | `gitGraph` |
| `type` in the result | `gitGraph` |
| Cargo feature | `git` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/gitgraph.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Gantt chart](07-gantt.md) · Next: [Mindmap](09-mindmap.md)
