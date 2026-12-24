# Quick start

## Node.js and Bun

```ts
import { render } from "@farhnkrnapratma/pelers";

const { svg, width, height } = render(`flowchart LR
  A[Write] --> B{Valid?}
  B -->|yes| C([Publish])
  B -->|no| A`);
```

`svg` is a complete `<svg>` element as a string. Insert it into HTML, save it as a `.svg` file, or send it in a response. `width` and `height` are its natural size in pixels. `render` runs synchronously and throws a `PelersError` when the source is invalid.

## In a browser

With a bundler, the same import loads WebAssembly. `mount` renders into an element, keeps it up to date when the element resizes, and adds zoom controls when the diagram is wider than its container:

```ts
import { mount } from "@farhnkrnapratma/pelers";

mount(document.querySelector("#diagram")!, "pie\n  \"Docs\": 60\n  \"Code\": 40");
```

## Rust

```rust
use pelers::{ParseOptions, RenderOptions, parse_with, render_with};

let model = parse_with("flowchart LR\n  A --> B", &ParseOptions::default())?;
let rendered = render_with(&model, &RenderOptions::default())?;
println!("{}", rendered.svg);
```

## Command line

```sh
echo 'flowchart LR
  A --> B' | pelers > diagram.svg
```

## Make it match your page

The SVG takes its colours, fonts and corner radius from CSS variables, with a light theme as the fallback:

```css
.dark .pelers {
  --pelers-bg: #0d1117;
  --pelers-fg: #e6edf3;
  --pelers-line: #8b949e;
}
```

See [Theming](../02-guides/03-theming.md).
