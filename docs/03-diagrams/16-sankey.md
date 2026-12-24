# Sankey diagram

Flows between nodes, with widths proportional to their values. The data is CSV: source, target, value.

```mermaid
sankey

Visitors,Docs,60
Visitors,Blog,40
Docs,Install,35
Docs,Leave,25
```

| | |
| --- | --- |
| Header | `sankey`, `sankey-beta` |
| `type` in the result | `sankey` |
| Cargo feature | `sankey` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/sankey.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
