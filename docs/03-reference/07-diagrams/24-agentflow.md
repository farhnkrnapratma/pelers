# Agent flow

A flow of agent steps, with the same node and edge syntax as a flowchart.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
agentflow-beta LR
  user["User"] --> plan["Plan"]
  plan --> act["Act"]
  act --> user
```

Rendered with `render(source)`, the result reports:

```text
type: agentflow
mermaidType: agentflow
width: 580
height: 92
```

| | |
| --- | --- |
| Header | `agentflow-beta` |
| `type` in the result | `agentflow` |
| Cargo feature | `agentflow` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/agentflow.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Info](23-info.md) · Next: [Use case diagram](25-usecase.md)
