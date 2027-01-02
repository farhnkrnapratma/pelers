# Ishikawa diagram

A fishbone diagram: the effect first, then the categories of causes and their causes, structured by indentation.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
ishikawa-beta
    Slow page
    Network
        Large bundle
        No CDN
    Rendering
        Client-side diagrams
    Content
        Huge images
```

Rendered with `render(source)`, the result reports:

```text
type: ishikawa
mermaidType: ishikawa
width: 473
height: 209
```

| | |
| --- | --- |
| Header | `ishikawa`, `ishikawa-beta` |
| `type` in the result | `ishikawa` |
| Cargo feature | `ishikawa` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/ishikawa.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Swimlane](31-swimlane.md) · Next: [Event modeling](33-event-modeling.md)
