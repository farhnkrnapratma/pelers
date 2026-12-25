# Timeline

Events in chronological order, grouped by period.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
timeline
  title Project history
  2025 : Prototype
  2026 : Alpha : Docs site
  2027 : Stable
```

Rendered with `render(source)`, the result reports:

```text
type: timeline
mermaidType: timeline
width: 604
height: 218
```

| | |
| --- | --- |
| Header | `timeline` |
| `type` in the result | `timeline` |
| Cargo feature | `timeline` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/timeline.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Mindmap](09-mindmap.md) · Next: [User journey](11-journey.md)
