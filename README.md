<p align="center">
  <img src="assets/logo/pelers.svg" alt="Pelers" width="200">
</p>

# pelers

[![CircleCI](https://dl.circleci.com/status-badge/img/circleci/stZqvYiNAK17m5zy7ERCb/3MyzjfBswYtP68e4e1e9hk/tree/main.svg?style=svg)](https://dl.circleci.com/status-badge/redirect/circleci/stZqvYiNAK17m5zy7ERCb/3MyzjfBswYtP68e4e1e9hk/tree/main) [![codecov](https://codecov.io/gh/farhnkrnapratma/pelers/graph/badge.svg)](https://codecov.io/gh/farhnkrnapratma/pelers) [![npm](https://img.shields.io/npm/v/@farhnkrnapratma/pelers?label=npm)](https://www.npmjs.com/package/@farhnkrnapratma/pelers) [![crates.io](https://img.shields.io/crates/v/pelers?label=crates.io)](https://crates.io/crates/pelers) [![docs.rs](https://img.shields.io/docsrs/pelers)](https://docs.rs/pelers) [![Conventional Commits](https://img.shields.io/badge/Conventional_Commits-1.0.0-fe5196?logo=conventionalcommits&logoColor=white)](https://www.conventionalcommits.org) [![Built with Nix](https://img.shields.io/badge/built_with-Nix-5277C3?logo=nixos&logoColor=white)](https://nixos.org) [![Checked with Biome](https://img.shields.io/badge/Checked_with-Biome-60a5fa?style=flat&logo=biome)](https://biomejs.dev) ![License](https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-blue)

A fast Mermaid renderer that turns diagram source into themeable SVG, without a browser, a DOM or headless Chrome. The core is written in Rust and runs as a native addon in Node.js and Bun, as WebAssembly in browsers, as a Rust library and as a command-line tool.

pelers is a Rust port of [Pele](https://github.com/obsidianmd/pele) 1.13.0 by kepano (Obsidian). For all 33 diagram types it produces the same SVG as Pele on Pele's own test corpus, apart from a few [differences](https://github.com/farhnkrnapratma/pelers/blob/main/docs/05-differences-from-pele.md).

The documentation and a browser playground live at [pelers.fkp.my.id](https://pelers.fkp.my.id) ([source](https://github.com/farhnkrnapratma/pelers-website)).

> **Alpha.** The API follows Pele's and may still change before 1.0.0. The npm package moved from `pelers` to `@farhnkrnapratma/pelers` in 1.0.0-alpha4.

## Features

- **33 diagram types**: flowchart, sequence, class, state, ER, pie, gantt, gitGraph, mindmap, timeline, journey, xychart, quadrantChart, requirement, C4, sankey, block, packet, kanban, architecture, radar, treemap, info, agentflow, usecase, railroad, treeView, venn, cynefin, wardley, swimlane, ishikawa and eventmodeling.
- **Themeable output**: colours, fonts and corner radius come from `--pelers-*` CSS variables, so the same SVG follows a light or dark page.
- **Safe input handling**: link and image URLs are checked against scheme allow-lists, and input size, output size and edge count are capped.
- **Fast**: about 2.2 to 2.4 times faster than Pele on the server, and two orders of magnitude faster than Mermaid in the browser ([performance](https://github.com/farhnkrnapratma/pelers/blob/main/docs/04-performance.md)).

## Install

```sh
npm install @farhnkrnapratma/pelers   # or: bun add, pnpm add
cargo add pelers                      # Rust library
cargo install pelers --version <version>  # command-line renderer
```

While pelers is a pre-release, Cargo only installs it with an explicit version: replace `<version>` with the latest one on [crates.io](https://crates.io/crates/pelers).

The npm package ships prebuilt native addons for Linux, macOS and Windows, and WebAssembly for browsers.

## Usage

```ts
import { render } from "@farhnkrnapratma/pelers";

const { svg, width, height } = render("flowchart LR\n  A[Start] --> B[End]");
```

## Documentation

- [Getting started](https://github.com/farhnkrnapratma/pelers/blob/main/docs/01-getting-started/README.md): installation and a first diagram in Node.js, Bun, browsers, Rust and the command line
- [Guides](https://github.com/farhnkrnapratma/pelers/blob/main/docs/02-guides/README.md): rendering, browser builds and `mount`, theming, Rust and untrusted input
- [Diagrams](https://github.com/farhnkrnapratma/pelers/blob/main/docs/03-diagrams/README.md): all 33 types, each with an example
- [Reference](https://github.com/farhnkrnapratma/pelers/blob/main/docs/06-reference/README.md): the JavaScript API, render options, errors, limits, the command line and the Rust API
- [Performance](https://github.com/farhnkrnapratma/pelers/blob/main/docs/04-performance.md), [differences from Pele](https://github.com/farhnkrnapratma/pelers/blob/main/docs/05-differences-from-pele.md) and [Mermaid compatibility](https://github.com/farhnkrnapratma/pelers/blob/main/docs/07-topics/01-mermaid-compatibility.md)
- The website, with a playground: [pelers.fkp.my.id](https://pelers.fkp.my.id)

## Contributing

Bug reports and pull requests are welcome. [`CONTRIBUTING.md`](https://github.com/farhnkrnapratma/pelers/blob/main/CONTRIBUTING.md) explains how to build, test and submit changes.

## License

Licensed under either of the [Apache License, Version 2.0](https://github.com/farhnkrnapratma/pelers/blob/main/LICENSE-APACHE) or the [MIT License](https://github.com/farhnkrnapratma/pelers/blob/main/LICENSE-MIT), at your option. Unless you explicitly state otherwise, any contribution intentionally submitted for inclusion in this project by you, as defined in the Apache-2.0 license, shall be dual licensed as above, without any additional terms or conditions.

pelers is derived from Pele (© kepano, MIT License) and includes material from Mermaid and Lucide. Their notices are in [`NOTICE`](https://github.com/farhnkrnapratma/pelers/blob/main/NOTICE) and must stay with every copy of this code.
