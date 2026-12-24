# Documentation

pelers turns Mermaid diagram source into themeable SVG without a browser, a DOM or headless Chrome. It is a Rust port of [Pele](https://github.com/obsidianmd/pele) 1.13.0 and runs as a native addon in Node.js and Bun, as WebAssembly in browsers, as a Rust library and as a command-line tool. A browser playground lives at [pelers.fkp.my.id](https://pelers.fkp.my.id).

| Section | Read it to |
| --- | --- |
| [Getting started](01-getting-started/README.md) | Install pelers and render a first diagram |
| [Guides](02-guides/README.md) | Render on a server, choose a browser build, mount diagrams with zoom, theme the SVG, use the Rust crate, and handle untrusted input |
| [Diagrams](03-diagrams/README.md) | See every one of the 33 diagram types, with its header and an example |
| [Performance](04-performance.md) | Compare render times with Pele and Mermaid |
| [Differences from Pele](05-differences-from-pele.md) | Know where the output differs from Pele |
| [Reference](06-reference/README.md) | Look up the JavaScript API, every render option, error codes, limits, the command line and the Rust API |
| [Topics](07-topics/README.md) | Understand compatibility with Mermaid, and fix common problems |
