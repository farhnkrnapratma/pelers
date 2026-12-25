# Rust API

The full reference is on [docs.rs](https://docs.rs/pelers). These are the parts most programs use, all re-exported at the crate root unless a path is given.

| Item | Is |
| --- | --- |
| `parse(source)`, `parse_with(source, &ParseOptions)` | Parse source into a `ParsedDiagram` |
| `render(&ParsedDiagram)`, `render_with(&ParsedDiagram, &RenderOptions)` | Render a parsed diagram to a `RenderResult`, with default or given options |
| `api::render_batch(&[&str], threads)` | Render many sources in parallel |
| `detect_diagram(source)` | Detect the type; returns `Detected { diagram_type, mermaid_type }` |
| `ParseOptions` | `limit`, `max_edges`, `config` |
| `RenderOptions` | The [render options](02-render-options.md) in snake_case, each an `Option` |
| `ParsedDiagram` | `diagram_type`, `mermaid_type`, `model`, `title`, `config`, `source` |
| `RenderResult` | `svg`, `width`, `height`, `links`, `title` |
| `DiagramType`, `MermaidType` | Enums of the types; `as_str()` gives the names used in JavaScript |
| `PelersError`, `PelersErrorCode` | [Errors](03-errors.md) |
| `Config` | Mermaid configuration as a YAML-like value |

The `icons`, `math` and `measurer` options take closures wrapped in `pelers::util::hook::Hook`.

Cargo features are described in [Rust](../02-guides/04-rust.md#features-one-per-diagram-type).

## See also

- [Use the Rust crate](../02-guides/04-rust.md): rendering from Rust, step by step.
- [docs.rs/pelers](https://docs.rs/pelers): the full API.

---

[Index](../README.md) · Previous: [Command line](05-command-line.md) · Next: [Diagram types](07-diagrams/README.md)
