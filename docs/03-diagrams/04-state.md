# State diagram

States and the transitions between them.

```mermaid
stateDiagram-v2
  [*] --> Draft
  Draft --> Review: submit
  Review --> Published: approve
  Review --> Draft: reject
  Published --> [*]
```

| | |
| --- | --- |
| Header | `stateDiagram`, `stateDiagram-v2` |
| `type` in the result | `state` |
| Cargo feature | `state`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/stateDiagram.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
