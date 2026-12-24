# Render untrusted input

pelers is built to draw diagrams that readers or authors you do not control have written. This guide lists what it guarantees and what to set up yourself.

## Prerequisites

- pelers rendering in your app, on a server or in the browser ([Render diagrams](01-rendering.md)).

pelers is built to draw diagrams that readers or authors you do not control have written. This page lists what it guarantees and what to set up yourself.

## Links

Flowchart `click` lines and other link syntax become `<a>` elements. By default a link is kept only when its URL is `http`, `https`, `mailto`, `tel`, relative or a `#fragment`; `javascript:`, `data:` and every other scheme are dropped, and the kept links get `rel="noopener"`.

| Option | Effect |
| --- | --- |
| `links: false` | Drop every link |
| `linkSchemes` | The schemes allowed, replacing the default list |
| `linkRel` | The `rel` value, replacing `noopener`, for example `"nofollow noopener"` |

The links that were kept are listed in the result's `links`, so you can check or rewrite them.

## Images

Image nodes (for example `A@{ img: "https://…" }`) follow the same rules: `images: false` drops them and `imageSchemes` sets the allowed schemes.

## Size limits

| Option | Default | Caps |
| --- | --- | --- |
| `limit` | 50,000 characters | The diagram source |
| `outputLimit` | 4,000,000 characters | The SVG |
| `maxEdges` | 5,000 | The number of edges |

Going over a limit throws a `PelersError` with the code `limit`. Lower the limits for user content; raise them only for trusted, very large diagrams.

## Styles

Declarations in `style` and `classDef` lines (and the equivalent in other diagram types) are filtered before they reach the SVG:

- only presentation properties are kept: `fill`, `fill-opacity`, `stroke`, `stroke-width`, `stroke-dasharray`, `stroke-dashoffset`, `stroke-linecap`, `stroke-linejoin`, `stroke-opacity`, `opacity`, `rx` and `ry` for shapes, and `color`, `font-size`, `font-family`, `font-weight`, `font-style`, `text-decoration`, `letter-spacing` and `word-spacing` for text; any other property, such as `position` or `display`, is dropped;
- a value containing `url(`, `expression(`, `javascript:`, `@import`, `image-set`, a comment, or any of `<`, `>`, `{`, `}`, `;` and `\` is dropped, and `!important` is removed.

Authors can still recolour or resize the parts of their own diagram with these properties. Palette colours set in `themeVariables` are checked too, and a value that is not a plain colour is dropped.

## Inserting the SVG

Labels are escaped and URLs checked, so text in a diagram cannot add elements or scripts to the SVG. If your page runs an HTML sanitizer anyway, make sure it keeps SVG elements, `style` attributes and `class` names, or the diagram loses its layout and theme. `mount` takes a `sanitize` option: a function that turns the SVG string into a DOM node, so you can pass it through your own sanitizer before it is inserted.

The MDRS renderer, which uses pelers for Mermaid blocks, keeps pelers output intact through its sanitizer.

## Time and memory

Every layout is bounded by the limits above. Rendering runs synchronously, so on a server that renders user diagrams, render in a worker or with a timeout if a slow diagram must not hold up other requests.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| A link or image is missing | Its URL scheme is not allowed, or `links`/`images` is `false`. Check the result's `links` |
| The diagram loses its colours or layout after your sanitizer | The sanitizer removed SVG elements, `style` attributes or `class` names. Allow them for pelers output |
| `limit` errors | The diagram is over a limit. Raise it only for trusted input ([Limits](../03-reference/04-limits.md)) |

## Next steps

- [Render options](../03-reference/02-render-options.md#links-and-images): every link, image and limit option.
- [Limits](../03-reference/04-limits.md).

---

[Index](../README.md) · Previous: [Use the Rust crate](04-rust.md) · Next: [Reference](../03-reference/README.md)
