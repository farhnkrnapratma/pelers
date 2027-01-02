# Changelog

All notable changes are listed here, newest first. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versions follow [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html); a pre-release carries the day it was tagged (`X.Y.Z-alpha.YYYYMMDD.N`, `-beta.…`, `-rc.…`).

## [Unreleased]

## [0.1.0-alpha.20270102.2] - 2027-01-02

### Added

- `util::ordered::OrderedMap::get_or_insert_with`, which returns the value for a key and inserts one first when the key is missing.

### Changed

- **Breaking:** `diagrams::eventmodeling::model::EventModelingModel::lane` returns `Option<&EmLane>` and gives `None` for an unknown lane id instead of panicking.

### Fixed

- Parsing and rendering return a `syntax` or `semantic` error instead of panicking when a parser or diagram database finds its own state inconsistent.
- These public functions no longer panic and fall back instead. `svg::builder::esc`, `svg::theme::class_names` and `svg::theme::resolve_style` replace bytes that are not UTF-8. `svg::shapes::shape_size` and `svg::shapes::draw_shape` use the rectangle for an unknown shape. `util::jsnum::js_number_to_string` handles a missing exponent. `diagrams::common::tokens::title_value`, `acc_title_value` and `acc_descr_value` return an empty string when their keyword is missing.

## [0.1.0-alpha.20270102.1] - 2027-01-02

The first release of pelers: a Mermaid renderer that turns diagram source into themeable SVG without a browser, a DOM or headless Chrome.

### Added

- Rendering for 33 diagram types, from flowcharts, sequence, class, state and ER diagrams to gantt charts, mindmaps, sankey, C4 and Wardley maps, with `render`, `parse`, `detectType` and `supports`.
- The npm package `@pelers/pelers`: a prebuilt native addon for Node.js 20+ and Bun on Linux (x64 and arm64, glibc), macOS (x64 and arm64) and Windows (x64 and arm64), and three WebAssembly builds for browsers (fast, small and classic) with `mount` and lazy loading.
- The Rust crate `pelers`, with a feature per diagram type, and the `pelers` command, which renders files or standard input to SVG.
- Theming through `--pelers-*` CSS variables for colours, fonts and corner radius, so one SVG follows a page's light and dark mode.
- Protection for untrusted input: link and image URLs are checked against allow-lists, styles are filtered, and input size, output size and edge count are capped. Errors carry a code, line and column.
- Documentation: installation, a quick start, guides for rendering, browsers, theming, Rust and untrusted input, a reference for the JavaScript and Rust APIs, options, errors, limits, the command line and every diagram type, and notes on Mermaid compatibility and performance.

[Unreleased]: https://github.com/farhnkrnapratma/pelers/compare/v0.1.0-alpha.20270102.2...develop
[0.1.0-alpha.20270102.2]: https://github.com/farhnkrnapratma/pelers/compare/v0.1.0-alpha.20270102.1...v0.1.0-alpha.20270102.2
[0.1.0-alpha.20270102.1]: https://github.com/farhnkrnapratma/pelers/releases/tag/v0.1.0-alpha.20270102.1
