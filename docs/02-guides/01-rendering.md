# Rendering

## `render`

```ts
import { render } from "@farhnkrnapratma/pelers";

const result = render("pie\n  \"Docs\": 60\n  \"Code\": 40", { fontSize: 14 });
```

`render(source, options?)` takes diagram source and returns:

| Field | Value |
| --- | --- |
| `svg` | The `<svg>` element as a string |
| `width`, `height` | Its natural size in pixels |
| `type` | The diagram type, such as `"pie"` ([Diagrams](../03-diagrams/README.md)) |
| `mermaidType` | The exact Mermaid variant, such as `"flowchart-v2"` or `"railroadEbnf"` |
| `links` | `[{ id, href, internal }]`, the links the diagram kept |
| `title` | The diagram title, when it has one |

Invalid source throws a `PelersError` ([Errors](../06-reference/03-errors.md)).

## Parse once, render many times

`parse` checks the source and returns a model. `render` accepts the model in place of the source, which saves parsing when you draw the same diagram with different options, such as a small and a large version:

```ts
import { parse, render } from "@farhnkrnapratma/pelers";

const model = parse("flowchart LR\n  A --> B");
const small = render(model, { fontSize: 12, maxWidth: 320 });
const large = render(model, { fontSize: 18, padding: 16 });
```

`parse` takes only `limit`, `maxEdges` and `config`; the layout options go to `render`. `model.type`, `model.mermaidType` and `model.title` are available without rendering.

## Detecting diagrams

`detectType(text)` returns the diagram type named by the first line, or `null`. `supports(text)` is `true` when this build can draw that type; it is `false` for unknown text, and in the classic build for types outside it. Use them to decide whether a fenced code block is a diagram before rendering it.

## Size

By default the SVG is responsive: it has `width` and `height` attributes for its natural size and `max-width: 100%; height: auto`, so it shrinks to fit its container and never grows past its natural size. `responsive: false` drops that style and keeps the fixed size. Some diagrams that set a fixed width in their configuration are not responsive by default.

| Option | Effect |
| --- | --- |
| `maxWidth` | The width available. When the diagram is wider, pelers tries a tighter layout |
| `padding` | Space around the diagram |
| `fontSize` | The base text size; most measurements follow it |
| `autoDirection`, `directionBreakpoint` | When `maxWidth` is below the breakpoint (default 640) and a left-to-right diagram does not fit, draw it top to bottom if that is narrower. On by default; `autoDirection: false` turns it off |

## Fonts and text measurement

Layout depends on how wide each label is. In a browser, pelers measures text with a canvas using the `fontFamily` and `fontFamilyMono` you pass (default `sans-serif` and `monospace`), so labels fit the fonts on the page. Without a canvas, as on a server, it uses built-in font metrics. Pass a `measurer` (`{ width(text, size, style) }`) to use your own.

Widths are cached. When a web font finishes loading after a diagram was drawn, call `forgetTextWidths()` and render again; `mount` does this for you.

The `monospace` option sets parts of some diagrams in the monospace font: `"members"` (class diagrams), `"attributes"` (ER diagrams), `"files"` (tree views) and `"messages"` (sequence diagrams).

## Several diagrams on one page

Node and edge ids inside the SVG come from the diagram source (`A`, `L_A_B_0`, …), so two diagrams with the same node names repeat them. `idPrefix` (default `pelers`) sets the prefix of the ids pelers generates itself, such as the accessible title and description, sankey gradients and cynefin elements: give each diagram on a page its own prefix so those stay unique.

## Configuration

The `config` option takes the same configuration a diagram can set in YAML frontmatter or a `%%{init: …}%%` directive, for example `{ flowchart: { nodeSpacing: 80 } }`. Configuration in the diagram itself takes precedence over this option.

## Time

Gantt charts draw a marker at today's date. Pass `now` (a timestamp or a `Date`) to fix it, so the output is the same on every run.
