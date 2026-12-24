# Git graph

Commits, branches and merges.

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

| | |
| --- | --- |
| Header | `gitGraph` |
| `type` in the result | `gitGraph` |
| Cargo feature | `git` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/gitgraph.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
