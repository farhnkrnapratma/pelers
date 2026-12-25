# Gantt chart

Tasks on a timeline, with dependencies.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
gantt
  title Release
  dateFormat YYYY-MM-DD
  section Build
  Code      :a, 2027-01-04, 5d
  Test      :after a, 3d
  section Ship
  Release   :milestone, 2027-01-12, 0d
```

Rendered with `render(source)`, the result reports:

```text
type: gantt
mermaidType: gantt
width: 800
height: 167
```

| | |
| --- | --- |
| Header | `gantt` |
| `type` in the result | `gantt` |
| Cargo feature | `gantt`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/gantt.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- The today marker uses the `now` option, or the current time when it is not set. Pass `now` for reproducible output.
- `todayMarker off` hides it.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Pie chart](06-pie.md) · Next: [Git graph](08-git-graph.md)
