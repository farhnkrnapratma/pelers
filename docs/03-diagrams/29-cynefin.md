# Cynefin framework

The five domains of the Cynefin sense-making framework, with items in each.

```mermaid
cynefin-beta
  title Incident response
  complex
    "Find the root cause"
  complicated
    "Analyse slow queries"
  clear
    "Restart the service"
  chaotic
    "Page on-call"
  confusion
    "Unknown failure"
```

| | |
| --- | --- |
| Header | `cynefin-beta` |
| `type` in the result | `cynefin` |
| Cargo feature | `cynefin` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/cynefin.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- The domains are `complex`, `complicated`, `clear`, `chaotic` and `confusion`; each item is a quoted string, indented under its domain.
