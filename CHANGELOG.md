# Changelog

All notable changes are listed here, newest first. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). Versions follow ZeroVer: the major is always 0, so every version is `0.y.z` or a pre-release of one (`0.y.z-alpha.N`, `-beta.N`, `-rc.N`).

## [Unreleased]

## [0.1.0-alpha.1] - 2027-01-02

The first release of pelers: a Mermaid renderer that turns diagram source into themeable SVG without a browser, a DOM or headless Chrome.

### Added

- Rendering for 33 diagram types, from flowcharts, sequence, class, state and ER diagrams to gantt charts, mindmaps, sankey, C4 and Wardley maps, with `render`, `parse`, `detectType` and `supports`.
- The npm package `@farhnkrnapratma/pelers`: a prebuilt native addon for Node.js 20+ and Bun on Linux (x64 and arm64, glibc), macOS (x64 and arm64) and Windows (x64 and arm64), and three WebAssembly builds for browsers (fast, small and classic) with `mount` and lazy loading.
- The Rust crate `pelers`, with a feature per diagram type, and the `pelers` command, which renders files or standard input to SVG.
- Theming through `--pelers-*` CSS variables for colours, fonts and corner radius, so one SVG follows a page's light and dark mode.
- Protection for untrusted input: link and image URLs are checked against allow-lists, styles are filtered, and input size, output size and edge count are capped. Errors carry a code, line and column.
- Documentation: installation, a quick start, guides for rendering, browsers, theming, Rust and untrusted input, a reference for the JavaScript and Rust APIs, options, errors, limits, the command line and every diagram type, and notes on Mermaid compatibility and performance.

[Unreleased]: https://github.com/farhnkrnapratma/pelers/compare/v0.1.0-alpha.1...develop
[0.1.0-alpha.1]: https://github.com/farhnkrnapratma/pelers/releases/tag/v0.1.0-alpha.1
