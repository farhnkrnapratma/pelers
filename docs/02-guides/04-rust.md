# Rust

```sh
cargo add pelers
```

## Render

```rust
use pelers::{ParseOptions, RenderOptions, parse_with, render_with};

let model = parse_with("flowchart LR\n  A --> B", &ParseOptions::default())?;
let rendered = render_with(
    &model,
    &RenderOptions { font_size: Some(14.0), ..RenderOptions::default() },
)?;
println!("{} ({}×{})", rendered.svg, rendered.width, rendered.height);
```

`parse_with` returns a `ParsedDiagram` with `diagram_type`, `mermaid_type` and `title`; `render_with` returns a `RenderResult` with `svg`, `width`, `height`, `links` and `title`. Both return `Result<_, PelersError>`, whose `code` is a `PelersErrorCode` ([Errors](../06-reference/03-errors.md)). The options are the same as in JavaScript, in snake_case and wrapped in `Option` ([Render options](../06-reference/02-render-options.md)).

The full API is on [docs.rs](https://docs.rs/pelers).

## Features: one per diagram type

Each diagram type is a Cargo feature named after its module in `src/diagrams` (`flowchart`, `sequence`, `venn`, …; the [diagram pages](../03-diagrams/README.md) list each one). The default feature `all-diagrams` turns them all on, and `classic` turns on the classic Mermaid set: `class`, `er`, `flowchart`, `gantt`, `mindmap`, `pie`, `sequence` and `state`.

To build only some types and save compile time and binary size, turn off the defaults:

```toml
pelers = { version = "0.1.0-alpha.5", default-features = false, features = ["flowchart", "sequence"] }
```

A type that is detected but not compiled in fails with `PelersErrorCode::UnsupportedDiagram`.

## Many diagrams at once

`pelers::api::render_batch(&sources, threads)` renders a slice of sources on `threads` worker threads and returns one result per source, in order. The command-line tool uses it.

## Minimum Rust version

The crate uses the 2024 edition (Rust 1.85 or newer) and declares no `rust-version`.
