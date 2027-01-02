# Flowchart

Nodes joined by arrows, laid out in a direction: `TD`/`TB` (top to bottom), `BT`, `LR` or `RL`.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
flowchart LR
  A[Write] --> B{Valid?}
  B -->|yes| C([Publish])
  B -->|no| A
```

Rendered with `render(source)`, the result reports:

```text
type: flowchart
mermaidType: flowchart-v2
width: 463
height: 86
```

| | |
| --- | --- |
| Header | `flowchart`, `graph`, `flowchart-elk` |
| `type` in the result | `flowchart` |
| Cargo feature | `flowchart`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/flowchart.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Node shapes use the bracket forms (`[ ]`, `( )`, `{ }`, `[( )]`, …) or the `A@{ shape: …, label: "…" }` form.
- `subgraph … end` groups nodes; `classDef`, `class` and `style` set styles; `click` adds links, which follow the [link options](../02-render-options.md#links-and-images).
- `flowchart-elk` is accepted and drawn with the same layout as `flowchart`.
- The `autoDirection` option can turn a wide `LR` chart vertical on narrow widths.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Diagram types](README.md) · Next: [Sequence diagram](02-sequence.md)
