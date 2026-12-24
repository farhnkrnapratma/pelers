# Quadrant chart

Points placed in four quadrants by two values between 0 and 1.

```mermaid
quadrantChart
  title Effort and impact
  x-axis Low effort --> High effort
  y-axis Low impact --> High impact
  quadrant-1 Plan
  quadrant-2 Do first
  quadrant-3 Skip
  quadrant-4 Delegate
  Docs: [0.3, 0.8]
  Rewrite: [0.9, 0.6]
```

| | |
| --- | --- |
| Header | `quadrantChart` |
| `type` in the result | `quadrantChart` |
| Cargo feature | `quadrant` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/quadrantChart.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
