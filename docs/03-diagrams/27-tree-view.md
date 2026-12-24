# Tree view

A file-tree style hierarchy, structured by indentation.

```mermaid
treeView-beta
  "docs"
    "01-getting-started"
      "README.md"
    "02-guides"
  "src"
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
