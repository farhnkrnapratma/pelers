# Wardley map

Components placed by visibility and evolution, with their dependencies.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
wardley-beta
title Docs platform

component Reader [0.95, 0.70]
component Docs site [0.80, 0.60]
component Renderer [0.50, 0.40]

Reader -> Docs site
Docs site -> Renderer
```

Rendered with `render(source)`, the result reports:

```text
type: wardley
mermaidType: wardley
width: 846
height: 610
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

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Cynefin framework](29-cynefin.md) · Next: [Swimlane](31-swimlane.md)
