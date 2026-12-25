# User journey

The steps of a task with a satisfaction score from 1 to 5 and the people involved.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
journey
  title Publishing a post
  section Write
    Draft: 4: Author
    Review: 3: Author, Editor
  section Ship
    Publish: 5: Editor
```

Rendered with `render(source)`, the result reports:

```text
type: journey
mermaidType: journey
width: 496
height: 327
```

| | |
| --- | --- |
| Header | `journey` |
| `type` in the result | `journey` |
| Cargo feature | `journey` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/userJourney.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Timeline](10-timeline.md) · Next: [XY chart](12-xychart.md)
