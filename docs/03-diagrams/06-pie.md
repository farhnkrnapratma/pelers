# Pie chart

Proportions of a whole.

```mermaid
pie title Time spent
  "Writing" : 50
  "Reviewing" : 30
  "Meetings" : 20
```

| | |
| --- | --- |
| Header | `pie` |
| `type` in the result | `pie` |
| Cargo feature | `pie`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/pie.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Slices take their colours from `--pelers-series-1` to `--pelers-series-8`.
