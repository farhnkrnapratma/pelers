# Use the Rust crate

This guide renders diagrams from Rust: parsing and rendering with options, choosing diagram types with Cargo features, and rendering many diagrams on several threads.

## Prerequisites

- Rust 1.85 or later (the crate uses the 2024 edition).
- A Cargo project.

```sh
cargo add pelers
```

## Render

```rust
use pelers::{ParseOptions, RenderOptions, parse_with, render_with};

fn main() -> Result<(), pelers::PelersError> {
    let model = parse_with("flowchart LR\n  A --> B", &ParseOptions::default())?;
    let rendered = render_with(
        &model,
        &RenderOptions { font_size: Some(14.0), ..RenderOptions::default() },
    )?;
    println!("{} ({}×{})", rendered.svg, rendered.width, rendered.height);
    Ok(())
}
```

`parse_with` returns a `ParsedDiagram` with `diagram_type`, `mermaid_type` and `title`; `render_with` returns a `RenderResult` with `svg`, `width`, `height`, `links` and `title`. Both return `Result<_, PelersError>`, whose `code` is a `PelersErrorCode` ([Errors](../03-reference/03-errors.md)). The options are the same as in JavaScript, in snake_case and wrapped in `Option` ([Render options](../03-reference/02-render-options.md)).

The full API is on [docs.rs](https://docs.rs/pelers).

## Features: one per diagram type

Each diagram type is a Cargo feature named after its module in `src/diagrams` (`flowchart`, `sequence`, `venn`, …; the [diagram pages](../03-reference/07-diagrams/README.md) list each one). The default feature `all-diagrams` turns them all on, and `classic` turns on the classic Mermaid set: `class`, `er`, `flowchart`, `gantt`, `mindmap`, `pie`, `sequence` and `state`.

To build only some types and save compile time and binary size, turn off the defaults:

```toml
pelers = { version = "0.1.0-alpha.20270102.2", default-features = false, features = ["flowchart", "sequence"] }
```

A type that is detected but not compiled in fails with `PelersErrorCode::UnsupportedDiagram`.

## Many diagrams at once

`pelers::api::render_batch(&sources, threads)` renders a slice of sources on `threads` worker threads and returns one result per source, in order. The command-line tool uses it.

## Minimum Rust version

The crate uses the 2024 edition (Rust 1.85 or newer) and declares no `rust-version`.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `cargo add pelers` picks an old version | Name the version: `cargo add pelers@0.1.0-alpha.20270102.2` |
| `PelersErrorCode::UnsupportedDiagram` for a valid diagram | The type's Cargo feature is off. Add it to `features` |
| Long compile times | Turn off the default features and enable only the types you draw |

## Next steps

- [Rust API](../03-reference/06-rust-api.md) and [docs.rs](https://docs.rs/pelers).
- [Command line](../03-reference/05-command-line.md), built on the same crate.

---

[Index](../README.md) · Previous: [Theme the SVG](03-theming.md) · Next: [Render untrusted input](05-untrusted-input.md)
