# Railroad diagram

Grammar rules drawn as railroad tracks. The header picks the grammar notation: the default, EBNF, ABNF or PEG.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
railroad-ebnf-beta
digit = "0" | "1" | "2" ;
number = digit , { digit } ;
```

Rendered with `render(source)`, the result reports:

```text
type: railroad
mermaidType: railroadEbnf
width: 232
height: 269
```

| | |
| --- | --- |
| Header | `railroad-beta`, `railroad-ebnf-beta`, `railroad-abnf-beta`, `railroad-peg-beta` |
| `type` in the result | `railroad` |
| Cargo feature | `railroad` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/railroad.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Use case diagram](25-usecase.md) · Next: [Tree view](27-tree-view.md)
