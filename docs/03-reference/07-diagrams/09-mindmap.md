# Mindmap

A tree of ideas around a central topic, structured by indentation.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
mindmap
  root((Docs))
    Tutorials
    Guides
      Rendering
      Theming
    Reference
```

Rendered with `render(source)`, the result reports:

```text
type: mindmap
mermaidType: mindmap
width: 450
height: 124
```

| | |
| --- | --- |
| Header | `mindmap` |
| `type` in the result | `mindmap` |
| Cargo feature | `mindmap`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/mindmap.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Git graph](08-git-graph.md) · Next: [Timeline](10-timeline.md)
