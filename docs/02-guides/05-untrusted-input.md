# Untrusted input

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

Palette colours set in `themeVariables` are checked, and a value that is not a plain colour is dropped. Declarations in flowchart `style` and `classDef` lines are copied into the elements' `style` attributes as written, as Mermaid does. Inside an SVG they cannot run script, but they can change how the diagram looks, for example by hiding or moving parts of it. If authors must not restyle diagrams, strip `style` lines from the source before rendering, or filter the `style` attributes in the SVG.

## Inserting the SVG

Labels are escaped and URLs checked, so text in a diagram cannot add elements or scripts to the SVG. If your page runs an HTML sanitizer anyway, make sure it keeps SVG elements, `style` attributes and `class` names, or the diagram loses its layout and theme. `mount` takes a `sanitize` option: a function that turns the SVG string into a DOM node, so you can pass it through your own sanitizer before it is inserted.

The MDRS renderer, which uses pelers for Mermaid blocks, keeps pelers output intact through its sanitizer.

## Time and memory

Every layout is bounded by the limits above. Rendering runs synchronously, so on a server that renders user diagrams, render in a worker or with a timeout if a slow diagram must not hold up other requests.
