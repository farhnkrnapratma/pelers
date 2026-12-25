# Class diagram

Classes with their members and the relations between them.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
classDiagram
  class Animal {
    +String name
    +speak() String
  }
  class Dog
  Animal <|-- Dog
```

Rendered with `render(source)`, the result reports:

```text
type: class
mermaidType: classDiagram
width: 144
height: 238
```

| | |
| --- | --- |
| Header | `classDiagram` |
| `type` in the result | `class` |
| Cargo feature | `class`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/classDiagram.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- The `monospace` option can set members in the monospace font (`monospace: ["members"]`).

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Sequence diagram](02-sequence.md) · Next: [State diagram](04-state.md)
