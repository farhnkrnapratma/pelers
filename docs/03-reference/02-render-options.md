# Render options

Every option of `render`, `parse` and `mount`, with its type, default and effect.

`render` takes all of these. `parse` takes only `limit`, `maxEdges` and `config`. `mount` takes all of these plus its own.

## Layout

| Option | Type | Default | Effect |
| --- | --- | --- | --- |
| `fontSize` | `number` | `16` | Base text size in pixels |
| `fontFamily` | `string` | `"sans-serif"` | Font stack used to measure and draw text |
| `fontFamilyMono` | `string` | `"monospace"` | Monospace font stack |
| `monospace` | `("members" \| "attributes" \| "files" \| "messages")[]` | none | Parts drawn in the monospace font: class members, ER attributes, tree-view names, sequence messages |
| `maxWidth` | `number` | none | Width available; a wider diagram is redrawn tighter, or vertical (`autoDirection`) |
| `autoDirection` | `boolean` | `true` | Allow a left-to-right diagram to turn top-to-bottom when it does not fit `maxWidth` |
| `directionBreakpoint` | `number` | `640` | `autoDirection` only applies when `maxWidth` is below this |
| `padding` | `number` | per diagram | Space around the diagram |
| `responsive` | `boolean` | `true`, unless the diagram's configuration sets a fixed width | Add `max-width: 100%; height: auto` so the SVG shrinks to its container |
| `idPrefix` | `string` | `"pelers"` | Prefix of generated ids (accessible title and description, gradients) |

## Links and images

| Option | Type | Default | Effect |
| --- | --- | --- | --- |
| `links` | `boolean` | `true` | Keep links |
| `linkSchemes` | `string[]` | `http`, `https`, `mailto`, `tel` | Allowed URL schemes; relative URLs and fragments are always allowed |
| `linkRel` | `string` | `"noopener"` | The `rel` of every link |
| `images` | `boolean` | `true` | Keep images |
| `imageSchemes` | `string[]` | `http`, `https` and relative | Allowed image URL schemes |

## Limits

| Option | Type | Default | Effect |
| --- | --- | --- | --- |
| `limit` | `number` | `50000` | Longest source, in characters |
| `outputLimit` | `number` | `4000000` | Longest SVG, in characters |
| `maxEdges` | `number` | `5000` | Most edges |

## Callbacks

| Option | Type | Effect |
| --- | --- | --- |
| `measurer` | `{ width(text, size, style): number }` | Measures text, in place of the canvas or built-in metrics |
| `icons` | `(name) => string \| null \| undefined` | Returns the inner SVG markup (24×24 view box) for an icon name, in diagrams with icons such as architecture, mindmap, kanban and use case. It is asked first; `null` or `undefined` keeps the built-in icon, and a name with no built-in icon is drawn empty |
| `math` | `(tex, size) => { svg, width, height } \| { html, width, height } \| null` | Typesets `$$…$$` math in labels of block, class, ER, flowchart, kanban, mindmap, requirement, sequence, state, swimlane and use case diagrams. Without it, math stays as text |

## Other

| Option | Type | Effect |
| --- | --- | --- |
| `config` | `object` | Mermaid configuration, as in frontmatter or `%%{init: …}%%`; the diagram's own configuration wins |
| `now` | `number \| Date` | The current time, for gantt's today marker |

## `mount` only

| Option | Type | Effect |
| --- | --- | --- |
| `zoom` | `boolean \| "auto" \| ZoomOptions` | Pan and zoom; default `"auto"` ([Browsers](../02-guides/02-browsers.md#zoom)) |
| `sanitize` | `(svg: string) => Node` | Turns the SVG into the node to insert, in place of `innerHTML` |
| `onRender` | `(result) => void` | Called after each render |
| `onError` | `(error) => void` | Called when rendering fails |

`ZoomOptions` is `{ always?: boolean; maxScale?: number; controls?: boolean; labels?: { zoomIn?, zoomOut?, reset? } }`.

## See also

- [Render diagrams](../02-guides/01-rendering.md): sizing, fonts and configuration explained.
- [Render untrusted input](../02-guides/05-untrusted-input.md): the link, image and limit options for user content.
- [Theme the SVG](../02-guides/03-theming.md): styling that is not an option.

---

[Index](../README.md) · Previous: [JavaScript API](01-javascript-api.md) · Next: [Errors](03-errors.md)
