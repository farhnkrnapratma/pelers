# Block diagram

Blocks placed on a grid of columns, with optional arrows.

```mermaid
block
  columns 3
  input["Source"] space render["pelers"]
  input --> render
```

| | |
| --- | --- |
| Header | `block`, `block-beta` |
| `type` in the result | `block` |
| Cargo feature | `block` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/block.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
