<p align="center">
  <img src="assets/logo/pelers.svg" alt="Pelers" width="200">
</p>

# pelers

A fast Mermaid renderer that turns diagram source into themeable SVG, without a browser, a DOM or headless Chrome. It runs as a native addon in Node.js and Bun, as WebAssembly in browsers, as a Rust library and as a command-line tool.

[![CircleCI](https://dl.circleci.com/status-badge/img/circleci/stZqvYiNAK17m5zy7ERCb/3MyzjfBswYtP68e4e1e9hk/tree/main.svg?style=svg)](https://dl.circleci.com/status-badge/redirect/circleci/stZqvYiNAK17m5zy7ERCb/3MyzjfBswYtP68e4e1e9hk/tree/main) [![npm](https://img.shields.io/npm/v/@farhnkrnapratma/pelers?label=npm)](https://www.npmjs.com/package/@farhnkrnapratma/pelers) [![crates.io](https://img.shields.io/crates/v/pelers?label=crates.io)](https://crates.io/crates/pelers) ![License](https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-blue)

## Example

```ts
import { render } from "@farhnkrnapratma/pelers";

const { svg, width, height } = render(`flowchart LR
  A[Write] --> B{Valid?}
  B -->|yes| C([Publish])
  B -->|no| A`);
console.log(width, height);
console.log(svg.slice(0, 80));
```

Output:

```text
463 86
<svg xmlns="http://www.w3.org/2000/svg" class="pelers pelers-flowchart" viewBox=
```

`svg` is a complete `<svg>` element: put it in a page, save it as a file, or send it in a response. Try it in the browser at [pelers.fkp.my.id](https://pelers.fkp.my.id/playground).

## Quick start

```sh
bun add @farhnkrnapratma/pelers
echo 'import { render } from "@farhnkrnapratma/pelers";
await Bun.write("diagram.svg", render("pie\n  \"Docs\": 60\n  \"Code\": 40").svg);' > render.ts
bun render.ts
```

Open `diagram.svg` in a browser. [Quick start](https://github.com/farhnkrnapratma/pelers/blob/main/docs/01-getting-started/02-quick-start.md) does the same in Node.js, a browser, Rust and the command line.

## Features

- **33 diagram types**, from flowcharts, sequence and class diagrams to gantt charts, mindmaps, sankey, C4 and Wardley maps.
- **No browser needed:** render on a server, in a build step or in a worker; nothing runs a DOM or headless Chrome.
- **Follows your page's theme:** colours, fonts and corner radius come from `--pelers-*` CSS variables, so one SVG works in light and dark mode.
- **Safe for user content:** link and image URLs are checked against allow-lists, styles are filtered, and input size, output size and edge count are capped.
- **Fast:** a native addon on the server, and WebAssembly builds from 0.6 MB gzip in the browser.
- **Everywhere you need it:** npm package for Node.js, Bun and browsers, a Rust crate, and a `pelers` command.

## Documentation

[The documentation](https://github.com/farhnkrnapratma/pelers/blob/main/docs/README.md) has [installation](https://github.com/farhnkrnapratma/pelers/blob/main/docs/01-getting-started/01-installation.md) and a [quick start](https://github.com/farhnkrnapratma/pelers/blob/main/docs/01-getting-started/02-quick-start.md), task [guides](https://github.com/farhnkrnapratma/pelers/blob/main/docs/02-guides/README.md), a [reference](https://github.com/farhnkrnapratma/pelers/blob/main/docs/03-reference/README.md) with every option and all 33 diagram types, and [explanations](https://github.com/farhnkrnapratma/pelers/blob/main/docs/04-explanation/README.md). The website, with a playground, is [pelers.fkp.my.id](https://pelers.fkp.my.id).

## Contributing, security and license

- Contributing: [`CONTRIBUTING.md`](https://github.com/farhnkrnapratma/pelers/blob/main/CONTRIBUTING.md) explains how to build, test and submit changes.
- Code of conduct: everyone taking part in this project follows the [Code of Conduct](https://github.com/farhnkrnapratma/pelers/blob/main/CODE_OF_CONDUCT.md).
- Security: report vulnerabilities privately as described in [`SECURITY.md`](https://github.com/farhnkrnapratma/pelers/blob/main/SECURITY.md).
- License: [Apache-2.0](https://github.com/farhnkrnapratma/pelers/blob/main/LICENSE-APACHE) or [MIT](https://github.com/farhnkrnapratma/pelers/blob/main/LICENSE-MIT), at your option. Unless you explicitly state otherwise, any contribution intentionally submitted for inclusion in this project by you, as defined in the Apache-2.0 license, shall be dual licensed as above, without any additional terms or conditions.

pelers is derived from Pele (© kepano, MIT License) and includes material from Mermaid and Lucide. Their notices are in [`NOTICE`](https://github.com/farhnkrnapratma/pelers/blob/main/NOTICE) and must stay with every copy of this code.
