# XY chart

Bar and line series on x and y axes.

```mermaid
xychart
  title "Downloads"
  x-axis [Jan, Feb, Mar, Apr]
  y-axis "Thousands" 0 --> 50
  bar [12, 18, 30, 42]
  line [12, 18, 30, 42]
```

| | |
| --- | --- |
| Header | `xychart`, `xychart-beta` |
| `type` in the result | `xychart` |
| Cargo feature | `xychart` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/xyChart.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Tick values are rounded to 15 significant digits, so labels such as `0.30000000000000004` read `0.3` ([Differences from Pele](../05-differences-from-pele.md)).
