# Troubleshooting

## Labels overflow their boxes

The layout was measured with a different font from the one the SVG is drawn with. Pass the page's font stack as `fontFamily` (and `fontFamilyMono`) and set the same stack in `--pelers-font`. If the font is a web font that loads after the first render, use `mount`, which waits for fonts, or call `forgetTextWidths()` and render again once `document.fonts.ready` resolves ([Rendering](../02-guides/01-rendering.md#fonts-and-text-measurement)).

## `unsupported-diagram` for a valid diagram

- The classic build only has the classic Mermaid types; import the main or `/small` entry point instead ([Browsers](../02-guides/02-browsers.md#builds)).
- In Rust, the type's Cargo feature is off ([Rust](../02-guides/04-rust.md#features-one-per-diagram-type)).
- The first line must name the type (`flowchart LR`, `sequenceDiagram`, …). Check it with `detectType`.

## `fetch failed` when importing `/small`, `/classic` or `/lazy` in Node.js

Those entry points are WebAssembly builds that fetch their module over the network, as in a browser. In Node.js and Bun, import `@farhnkrnapratma/pelers` itself, which uses the native addon.

## Dark mode does not apply

Set the `--pelers-*` variables on `.pelers` or an ancestor, inside your dark-mode selector ([Theming](../02-guides/03-theming.md)). Mermaid's `theme: dark` has no effect ([Mermaid compatibility](01-mermaid-compatibility.md#themes-and-looks)).

## The diagram loses its colours or layout after sanitizing

The HTML sanitizer removed SVG elements, `style` attributes or `class` names. Allow them for pelers output, or give `mount` a `sanitize` function that keeps them ([Untrusted input](../02-guides/05-untrusted-input.md#inserting-the-svg)).

## A link or image is missing

Its URL scheme is not allowed, or `links`/`images` is `false`. Check the result's `links`, and see [Render options](../06-reference/02-render-options.md#links-and-images).

## `limit` errors on large diagrams

Raise `limit`, `maxEdges` or `outputLimit` for trusted input ([Limits](../06-reference/04-limits.md)).

## `cargo install pelers` finds nothing

pelers is a pre-release, which `cargo install` only installs with `--version <version>` ([Installation](../01-getting-started/01-installation.md#command-line)).
