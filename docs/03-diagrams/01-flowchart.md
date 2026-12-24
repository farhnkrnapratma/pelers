# Flowchart

Nodes joined by arrows, laid out in a direction: `TD`/`TB` (top to bottom), `BT`, `LR` or `RL`.

```mermaid
flowchart LR
  A[Write] --> B{Valid?}
  B -->|yes| C([Publish])
  B -->|no| A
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
- `subgraph … end` groups nodes; `classDef`, `class` and `style` set styles; `click` adds links, which follow the [link options](../06-reference/02-render-options.md#links-and-images).
- `flowchart-elk` is accepted and drawn with the same layout as `flowchart`.
- The `autoDirection` option can turn a wide `LR` chart vertical on narrow widths.
