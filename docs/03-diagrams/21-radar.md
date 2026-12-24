# Radar chart

Several series compared across shared axes.

```mermaid
radar-beta
  axis s["Speed"], z["Size"], c["Coverage"]
  curve a["fast build"]{90, 40, 100}
  curve b["small build"]{70, 70, 100}
  max 100
  min 0
```

| | |
| --- | --- |
| Header | `radar-beta` |
| `type` in the result | `radar` |
| Cargo feature | `radar` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/radar.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
