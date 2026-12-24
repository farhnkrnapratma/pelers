# Kanban board

Columns of cards.

```mermaid
kanban
  todo[To do]
    docs[Write the guide]
  doing[In progress]
    perf[Profile the renderer]@{ priority: 'High' }
  done[Done]
    rel[Release alpha]
```

| | |
| --- | --- |
| Header | `kanban` |
| `type` in the result | `kanban` |
| Cargo feature | `kanban` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/kanban.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
