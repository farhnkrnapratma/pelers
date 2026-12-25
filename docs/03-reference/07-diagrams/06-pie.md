# Pie chart

Proportions of a whole.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
pie title Time spent
  "Writing" : 50
  "Reviewing" : 30
  "Meetings" : 20
```

Rendered with `render(source)`, the result reports:

```text
type: pie
mermaidType: pie
width: 373
height: 296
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

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Entity relationship diagram](05-er.md) · Next: [Gantt chart](07-gantt.md)
