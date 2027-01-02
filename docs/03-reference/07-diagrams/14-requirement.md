# Requirement diagram

Requirements, the elements that satisfy them, and their relationships.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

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

Rendered with `render(source)`, the result reports:

```text
type: requirement
mermaidType: requirement
width: 268
height: 378
```

| | |
| --- | --- |
| Header | `requirementDiagram` |
| `type` in the result | `requirement` |
| Cargo feature | `requirement` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/requirementDiagram.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Quadrant chart](13-quadrant-chart.md) · Next: [C4 diagram](15-c4.md)
