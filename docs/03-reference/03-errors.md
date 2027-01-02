# Errors

What `render` and `parse` throw, every error code, and the common problems behind them.

`render` and `parse` throw a `PelersError` (a subclass of `Error`) when they cannot draw the source:

```ts
import { PelersError, render } from "@pelers/pelers";

try {
  render("flowchart LR\n  A-->");
} catch (error) {
  if (error instanceof PelersError) {
    console.log(error.code, error.line, error.column); // syntax 2 7
    console.log(error.snippet); // " A-->\n-----^"
  }
}
```

| Field | Value |
| --- | --- |
| `message` | What went wrong, in Mermaid's wording where Mermaid has one (`Parse error on line 2: …`) |
| `code` | One of the codes below |
| `type` | The diagram type, or `null` when none was detected |
| `mermaidType` | The exact Mermaid variant, or `null` |
| `line`, `column` | Where the problem is, counted from 1; `0` when it has no position |
| `snippet` | The source line with a `^` under the column, or empty |

## Codes

| Code | Thrown when | Example |
| --- | --- | --- |
| `unsupported-diagram` | No diagram type is detected, or this build does not include the type (the classic build, or a Rust build without its feature) | `No diagram type detected for the given text.` |
| `syntax` | The source does not parse | `Parse error on line 2: …` |
| `semantic` | The source parses but describes something that cannot be drawn, such as a reference to an undefined element | |
| `limit` | The source, the output or the edge count is over a [limit](04-limits.md) | `Edge limit exceeded. The limit is 5.` |

`mount` does not throw: it shows the message in the element and passes the error to `onError`.

In Rust the same information is in `pelers::PelersError`, with `code: PelersErrorCode` (`UnsupportedDiagram`, `Syntax`, `Semantic`, `Limit`) and `diagram_type`/`mermaid_type` as `Option<String>`.

A parser or diagram database that finds its own state inconsistent returns a `syntax` or `semantic` error instead of panicking.

## Common problems

| Problem | Cause | Fix |
| --- | --- | --- |
| Labels overflow their boxes | The layout was measured with another font than the one the SVG is drawn with | Pass the page's font stack as `fontFamily` (and `fontFamilyMono`) and set the same stack in `--pelers-font`. For a web font that loads later, use `mount`, or call `forgetTextWidths()` and render again after `document.fonts.ready` ([Render diagrams](../02-guides/01-rendering.md#fonts-and-text-measurement)) |
| `unsupported-diagram` for a valid diagram | The classic build lacks the type; in Rust its Cargo feature is off; or the first line does not name the type | Import the main or `/small` entry point; turn the feature on; check the header with `detectType` |
| `fetch failed` when importing `/small`, `/classic` or `/lazy` in Node.js | Those entry points are WebAssembly builds that fetch their module, as in a browser | In Node.js and Bun, import `@pelers/pelers` itself |
| Dark mode does not apply | The `--pelers-*` variables are not set inside your dark-mode selector. Mermaid's `theme: dark` has no effect | Set them on `.pelers` or an ancestor ([Theme the SVG](../02-guides/03-theming.md)) |
| The diagram loses its colors or layout after sanitizing | The HTML sanitizer removed SVG elements, `style` attributes or `class` names | Allow them for pelers output, or give `mount` a `sanitize` function that keeps them |
| A link or image is missing | Its URL scheme is not allowed, or `links`/`images` is `false` | Check the result's `links`, and the [link and image options](02-render-options.md#links-and-images) |
| `limit` errors on large diagrams | The diagram is over a limit | Raise `limit`, `maxEdges` or `outputLimit` for trusted input ([Limits](04-limits.md)) |
| `cargo install pelers` finds nothing | `cargo install` only installs a pre-release when you name the version | `cargo install pelers --version <version>` |

## See also

- [Limits](04-limits.md): the limits behind the `limit` code.
- [Mermaid compatibility](../04-explanation/01-mermaid-compatibility.md): Mermaid features that are accepted but have no effect.

---

[Index](../README.md) · Previous: [Render options](02-render-options.md) · Next: [Limits](04-limits.md)
