# Class diagram

Classes with their members and the relations between them.

```mermaid
classDiagram
  class Animal {
    +String name
    +speak() String
  }
  class Dog
  Animal <|-- Dog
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
