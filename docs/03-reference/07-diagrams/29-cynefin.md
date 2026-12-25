# Cynefin framework

The five domains of the Cynefin sense-making framework, with items in each.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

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

Rendered with `render(source)`, the result reports:

```text
type: cynefin
mermaidType: cynefin
width: 656
height: 492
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

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Venn diagram](28-venn.md) · Next: [Wardley map](30-wardley.md)
