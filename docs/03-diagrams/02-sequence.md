# Sequence diagram

Messages between participants over time.

```mermaid
sequenceDiagram
  participant B as Browser
  participant S as Server
  B->>S: GET /page
  S-->>B: 200 OK
  Note over B,S: Rendered on the server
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
