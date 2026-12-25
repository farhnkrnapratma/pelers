# Quick start

This tutorial renders one diagram to an SVG file with Node.js or Bun, then shows the same diagram in a browser, from Rust and on the command line. Each part stands alone: do the one for your platform. The JavaScript part takes about five minutes.

## Prerequisites

- pelers installed for your platform ([Installation](01-installation.md)).
- For the JavaScript part, an empty folder with a `package.json` that has `"type": "module"`.

## 1. Render to a file in Node.js or Bun

Create `render.mjs`:

```js
import { writeFileSync } from "node:fs";
import { render } from "@farhnkrnapratma/pelers";

const { svg, width, height, type } = render(`flowchart LR
  A[Write] --> B{Valid?}
  B -->|yes| C([Publish])
  B -->|no| A`);

writeFileSync("diagram.svg", svg);
console.log(`${type}: ${width}×${height}`);
```

Run it:

```sh
node render.mjs
```

Output:

```text
flowchart: 463×86
```

What happened:

- `render` parsed the Mermaid source and drew it with the native addon. It runs synchronously.
- `svg` is a complete `<svg>` element, now saved as `diagram.svg`; open it in a browser to see the flowchart.
- `width` and `height` are its natural size in pixels, and `type` is the diagram type the header named.

## 2. See what an error looks like

Change the source to something incomplete and run it again:

```js
import { PelersError, render } from "@farhnkrnapratma/pelers";

try {
  render("flowchart LR\n  A-->");
} catch (error) {
  if (error instanceof PelersError) console.log(error.code, error.line, error.column);
}
```

Output:

```text
syntax 2 7
```

`render` throws a `PelersError` with a code and the position of the problem. [Errors](../03-reference/03-errors.md) lists every code.

## 3. In a browser

With a bundler, the same import loads WebAssembly. `mount` renders into an element, re-renders when the element is resized, and adds zoom controls when the diagram is wider than its container:

```ts
import { mount } from "@farhnkrnapratma/pelers";

mount(document.querySelector("#diagram")!, "pie\n  \"Docs\": 60\n  \"Code\": 40");
```

The page needs an element with `id="diagram"`. [Use pelers in a browser](../02-guides/02-browsers.md) covers the builds and the script-tag version for pages without a bundler.

## 4. In Rust

```rust
use pelers::{ParseOptions, RenderOptions, parse_with, render_with};

fn main() -> Result<(), pelers::PelersError> {
    let model = parse_with("flowchart LR\n  A --> B", &ParseOptions::default())?;
    let rendered = render_with(&model, &RenderOptions::default())?;
    println!("{}×{}", rendered.width, rendered.height);
    Ok(())
}
```

Run it with `cargo run`.

Output:

```text
160×64
```

## 5. On the command line

```sh
printf 'flowchart LR\n  A --> B\n' | pelers > diagram.svg
head -c 80 diagram.svg
```

Output:

```text
<svg xmlns="http://www.w3.org/2000/svg" class="pelers pelers-flowchart" viewBox=
```

## 6. Make it match your page

The SVG takes its colours, fonts and corner radius from CSS variables, with a light theme as the fallback. Add this to your page's CSS for dark mode:

```css
.dark .pelers {
  --pelers-bg: #0d1117;
  --pelers-fg: #e6edf3;
  --pelers-line: #8b949e;
}
```

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `SyntaxError: Cannot use import statement outside a module` | Add `"type": "module"` to `package.json`, or name the file `.mjs` |
| `fetch failed` in Node.js | You imported `/small`, `/classic` or `/lazy`, which are browser builds. Import `@farhnkrnapratma/pelers` |
| `pelers: command not found` | Install the command with `cargo install pelers --version 0.1.0-alpha.1`, and check that `~/.cargo/bin` is on your `PATH` |

## Next steps

- [Render diagrams](../02-guides/01-rendering.md): options, sizing and fonts.
- [Theme the SVG](../02-guides/03-theming.md): every CSS variable.
- [Diagram types](../03-reference/07-diagrams/README.md): all 33 types.

---

[Index](../README.md) · Previous: [Installation](01-installation.md) · Next: [Guides](../02-guides/README.md)
