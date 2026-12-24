# Swimlane

A flowchart whose subgraphs become lanes, for processes that cross teams.

```mermaid
swimlane-beta
  subgraph Author
    draft[Write draft]
  end
  subgraph Editor
    review[Review]
  end
  draft --> review
```

| | |
| --- | --- |
| Header | `swimlane-beta` |
| `type` in the result | `swimlane` |
| Cargo feature | `flowchart`, also in `classic` |
| Classic npm build | yes |

## Syntax

pelers follows the syntax of Pele 1.13.0.

## Notes

- Swimlanes are part of the `flowchart` feature.
