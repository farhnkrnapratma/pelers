# Wardley map

Components placed by visibility and evolution, with their dependencies.

```mermaid
wardley-beta
title Docs platform

component Reader [0.95, 0.70]
component Docs site [0.80, 0.60]
component Renderer [0.50, 0.40]

Reader -> Docs site
Docs site -> Renderer
```

| | |
| --- | --- |
| Header | `wardley-beta` |
| `type` in the result | `wardley` |
| Cargo feature | `wardley` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/wardley.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Coordinates are `[visibility, evolution]`, each between 0 and 1.
