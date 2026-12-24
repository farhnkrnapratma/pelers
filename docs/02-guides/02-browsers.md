# Use pelers in a browser

This guide renders diagrams in the browser: choosing a WebAssembly build, loading it only when needed, using it without a bundler, and mounting diagrams that re-render on resize and zoom.

## Prerequisites

- pelers installed in a web project built with Vite, webpack, esbuild or another bundler that honours the `browser` export condition, or a plain HTML page for the script-tag build.
- A content security policy, if you have one, that allows WebAssembly: `'wasm-unsafe-eval'` in `script-src`.

In a browser, pelers runs as WebAssembly. With a bundler that honours the `browser` export condition, `import … from "@farhnkrnapratma/pelers"` picks it and loads the module before your code runs.

## Builds

| Import (from `@farhnkrnapratma/pelers`) | Build | Size (gzip) |
| --- | --- | --- |
| `.`, `/lazy`, `/global` | fast | 1.5 MB |
| `/small`, `/small/lazy`, `/small/global` | small | 0.96 MB |
| `/classic`, `/classic/lazy`, `/classic/global` | classic | 0.60 MB |

All builds draw the same SVG. The fast build renders faster; the small build downloads less. The classic build is the small build cut down to the classic Mermaid diagrams (flowchart and swimlane, sequence, class, state, ER, gantt, pie and mindmap); any other type throws a `PelersError` with the code `unsupported-diagram`, and `supports()` returns `false` for it. The `small` and `classic` builds are WebAssembly only, for browsers; in Node.js and Bun use the main import, which loads the native addon.

## Loading on demand

The `/lazy` entry points keep the module out of the initial bundle. `renderAsync` and `mountAsync` load it on first use:

```ts
import { mountAsync } from "@farhnkrnapratma/pelers/lazy";

for (const block of document.querySelectorAll("pre.mermaid")) {
  const host = document.createElement("div");
  block.replaceWith(host);
  await mountAsync(host, block.textContent ?? "");
}
```

`load()` loads the module without rendering, and resolves to `true`. `load(type)` resolves to whether that diagram type is available in the build. After loading, the synchronous `render` and `mount` from the same entry point work too.

## Without a bundler

The `/global` builds are classic scripts that set `globalThis.pelers`:

```html
<script src="https://cdn.jsdelivr.net/npm/@farhnkrnapratma/pelers/dist/pelers.global.js"></script>
<script>
  document.body.insertAdjacentHTML("beforeend", pelers.render("flowchart LR\n  A --> B").svg);
</script>
```

Pin a version in the URL in production.

## `mount`

`mount(element, source, options?)` renders into an element and looks after it:

- it waits until the element is visible and the page's fonts have loaded, so labels are measured with the right font;
- it renders again when the element is resized;
- on an error it shows the message in the element, keeping the last good diagram if there was one, and calls `onError`;
- it calls `onRender` with the result after each render.

It returns a handle:

| Member | Does |
| --- | --- |
| `update(source, options?)` | Draws new source, for live previews |
| `refresh()` | Renders again with the same source |
| `destroy()` | Stops observing and removes the zoom controls |
| `result`, `source`, `error`, `zoom` | The current state |

By default `mount` inserts the SVG with `innerHTML`. Pass `sanitize: (svg) => Node` to insert the node your sanitizer returns instead ([Untrusted input](05-untrusted-input.md)).

## Zoom

`zoom` controls pan and zoom on mounted diagrams:

| Value | Behaviour |
| --- | --- |
| `"auto"` (default) | Zoom controls appear when the diagram is wider than its container |
| `true` | Always zoomable |
| `false` | No zoom |
| `{ always, maxScale, controls, labels }` | `maxScale` defaults to 3; `controls: false` hides the buttons; `labels` sets their accessible names |

`enableZoom(element, options?)` adds the same behaviour to an SVG you inserted yourself. The controls take their position from `--pelers-zoom-top`, `--pelers-zoom-right`, `--pelers-zoom-bottom` and `--pelers-zoom-left`.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `Refused to compile or instantiate WebAssembly module` in the console | Add `'wasm-unsafe-eval'` to `script-src` in your content security policy |
| `unsupported-diagram` with the classic build | The classic build only has the classic Mermaid types. Import the main or `/small` entry point |
| `fetch failed` when importing `/small`, `/classic` or `/lazy` in Node.js | Those builds are for browsers. In Node.js and Bun, import `@farhnkrnapratma/pelers` itself |
| Labels are cut off after a web font loads | Use `mount`, which waits for fonts, or call `forgetTextWidths()` and render again |

## Next steps

- [Theme the SVG](03-theming.md) for light and dark mode.
- [Render untrusted input](05-untrusted-input.md) before mounting user diagrams.

---

[Index](../README.md) · Previous: [Render diagrams](01-rendering.md) · Next: [Theme the SVG](03-theming.md)
