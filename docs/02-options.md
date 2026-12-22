# Options

The most used `RenderOptions`:

| Option                                     | Purpose                                                                   |
| ------------------------------------------ | ------------------------------------------------------------------------- |
| `fontSize`, `fontFamily`, `fontFamilyMono` | Text size and font stacks                                                 |
| `maxWidth`, `padding`, `responsive`        | Layout width, outer padding, and whether the SVG scales to its container |
| `autoDirection`, `directionBreakpoint`     | Turn wide diagrams vertical on narrow widths                              |
| `idPrefix`                                 | Prefix for element ids, for several diagrams on one page                  |
| `links`, `linkSchemes`, `linkRel`          | Whether links are kept, which URL schemes they may use, and their `rel`   |
| `images`, `imageSchemes`                   | The same for images                                                       |
| `limit`, `outputLimit`, `maxEdges`         | Caps on input size, output size and edge count                            |
| `icons`, `math`, `measurer`                | Callbacks for icons, math markup and text measurement                     |
| `config`                                   | Mermaid configuration, as in a `%%{init: …}%%` directive                  |
| `now`                                      | The current time, for gantt's today marker                                |

Every option and type is declared in [`index.d.ts`](../index.d.ts).
