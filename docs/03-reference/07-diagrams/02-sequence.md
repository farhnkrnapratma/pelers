# Sequence diagram

Messages between participants over time.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
sequenceDiagram
  participant B as Browser
  participant S as Server
  B->>S: GET /page
  S-->>B: 200 OK
  Note over B,S: Rendered on the server
```

Rendered with `render(source)`, the result reports:

```text
type: sequence
mermaidType: sequence
width: 236
height: 247
```

| | |
| --- | --- |
| Header | `sequenceDiagram` |
| `type` in the result | `sequence` |
| Cargo feature | `sequence`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/sequenceDiagram.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- `participant` and `actor` declare lifelines; arrows `->>`, `-->>`, `-x`, `-)` and their variants carry messages.
- `loop`, `alt`/`else`, `opt`, `par`, `critical` and `break` blocks, `Note`, `activate`/`deactivate` and `autonumber` are supported.
- The `monospace` option can set message text in the monospace font (`monospace: ["messages"]`).

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Flowchart](01-flowchart.md) · Next: [Class diagram](03-class.md)
