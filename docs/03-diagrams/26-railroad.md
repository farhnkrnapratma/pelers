# Railroad diagram

Grammar rules drawn as railroad tracks. The header picks the grammar notation: the default, EBNF, ABNF or PEG.

```mermaid
railroad-ebnf-beta
digit = "0" | "1" | "2" ;
number = digit , { digit } ;
```

| | |
| --- | --- |
| Header | `railroad-beta`, `railroad-ebnf-beta`, `railroad-abnf-beta`, `railroad-peg-beta` |
| `type` in the result | `railroad` |
| Cargo feature | `railroad` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/railroad.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
