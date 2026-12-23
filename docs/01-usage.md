# Usage

## Platforms

The npm package ships prebuilt native addons as optional dependencies, so nothing is compiled on install:

| OS      | Architectures                                                   |
| ------- | --------------------------------------------------------------- |
| Linux   | x64 and arm64 (glibc and musl), armv7, ppc64le, s390x, riscv64 |
| macOS   | arm64, x64                                                      |
| Windows | x64, arm64, ia32                                                |

Browsers get the WebAssembly build through the package's `browser` export.

## Node.js and Bun

```ts
import { render } from "@farhnkrnapratma/pelers";

const { svg, width, height } = render("flowchart LR\n  A[Start] --> B[End]");
```

`render` accepts diagram source or a model returned by `parse`, so a diagram can be parsed once and rendered with different options:

```ts
import { parse, render } from "@farhnkrnapratma/pelers";

const model = parse('pie\n  "Dogs": 3\n  "Cats": 1');
const small = render(model, { fontSize: 12, maxWidth: 320 });
const large = render(model, { fontSize: 18, padding: 16 });
```

`render` returns `{ svg, width, height, links, type, mermaidType, title? }`. Invalid source throws a `PelersError` with `code`, `type`, `mermaidType`, `line`, `column` and `snippet`. `detectType` and `supports` tell whether a text is a diagram pelers can render.

## Browsers

With a bundler, import the package as above: the `browser` export resolves to WebAssembly. `mount` renders into an element and can add pan and zoom:

```ts
import { mount } from "@farhnkrnapratma/pelers";

mount(document.querySelector("#diagram"), source, { zoom: "auto" });
```

To keep the WebAssembly module out of the initial bundle, import from `@farhnkrnapratma/pelers/lazy` and use `renderAsync` or `mountAsync`, which load the module on first use. Without a bundler, load `@farhnkrnapratma/pelers/global` with a `<script>` tag and call `globalThis.pelers.render`.

| Import (from `@farhnkrnapratma/pelers`)        | Build   | Size (gzip) |
| ---------------------------------------------- | ------- | ----------- |
| `.`, `/lazy`, `/global`                        | fast    | 1.5 MB      |
| `/small`, `/small/lazy`, `/small/global`       | small   | 0.96 MB     |
| `/classic`, `/classic/lazy`, `/classic/global` | classic | 0.60 MB     |

All builds render the same SVG. The fast build renders faster; the small build downloads less. The classic build is the small build cut down to the classic Mermaid diagrams (flowchart, sequence, class, state, ER, gantt, pie and mindmap); any other type throws a `PelersError` with code `unsupported-diagram`.

## Rust

```rust
use pelers::{ParseOptions, RenderOptions, parse_with, render_with};

let model = parse_with("flowchart LR\n  A --> B", &ParseOptions::default())?;
let rendered = render_with(&model, &RenderOptions::default())?;
println!("{}", rendered.svg);
```

Each diagram type is a Cargo feature named after its module in `src/diagrams` (`flowchart`, `sequence`, `venn`, …). The `all-diagrams` default feature turns them all on, and `classic` turns on the classic Mermaid set. To build only some types, turn off the defaults:

```toml
pelers = { version = "1", default-features = false, features = ["flowchart", "sequence"] }
```

A type that is detected but not compiled in fails with `PelersErrorCode::UnsupportedDiagram`. The command-line tool always includes every type.

## Command line

```sh
pelers diagram.mmd > diagram.svg     # one file to stdout
pelers --out svg/ docs/*.mmd         # one SVG per file, rendered in parallel
cat diagram.mmd | pelers             # from stdin
```

`--threads N` sets the number of worker threads. The exit status is non-zero if any input fails to render.
