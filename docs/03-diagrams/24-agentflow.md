# Agent flow

A flow of agent steps, with the same node and edge syntax as a flowchart.

```mermaid
agentflow-beta LR
  user["User"] --> plan["Plan"]
  plan --> act["Act"]
  act --> user
```

| | |
| --- | --- |
| Header | `agentflow-beta` |
| `type` in the result | `agentflow` |
| Cargo feature | `agentflow` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/agentflow.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
