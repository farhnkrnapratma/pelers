# Tree view

A file-tree style hierarchy, structured by indentation.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
treeView-beta
  "docs"
    "01-getting-started"
      "README.md"
    "02-guides"
  "src"
```

Rendered with `render(source)`, the result reports:

```text
type: treeView
mermaidType: treeView
width: 162
height: 156
```

| | |
| --- | --- |
| Header | `treeView-beta` |
| `type` in the result | `treeView` |
| Cargo feature | `treeview` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/treeView.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- The `monospace` option can set the names in the monospace font (`monospace: ["files"]`).

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Railroad diagram](26-railroad.md) · Next: [Venn diagram](28-venn.md)
