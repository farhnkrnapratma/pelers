# Requirement diagram

Requirements, the elements that satisfy them, and their relationships.

```mermaid
requirementDiagram
  requirement render_fast {
    id: 1
    text: Render in under 10 ms
    risk: medium
    verifymethod: test
  }
  element renderer {
    type: library
  }
  renderer - satisfies -> render_fast
```

| | |
| --- | --- |
| Header | `requirementDiagram` |
| `type` in the result | `requirement` |
| Cargo feature | `requirement` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/requirementDiagram.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
