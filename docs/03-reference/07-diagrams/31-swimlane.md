# Swimlane

A flowchart whose subgraphs become lanes, for processes that cross teams.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
swimlane-beta
  subgraph Author
    draft[Write draft]
  end
  subgraph Editor
    review[Review]
  end
  draft --> review
```

Rendered with `render(source)`, the result reports:

```text
type: swimlane
mermaidType: swimlane
width: 311
height: 216
```

| | |
| --- | --- |
| Header | `swimlane-beta` |
| `type` in the result | `swimlane` |
| Cargo feature | `flowchart`, also in `classic` |
| Classic npm build | yes |

## Syntax

pelers follows the syntax of Pele 1.13.0.

## Notes

- Swimlanes are part of the `flowchart` feature.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Wardley map](30-wardley.md) · Next: [Ishikawa diagram](32-ishikawa.md)
