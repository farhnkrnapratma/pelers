# JavaScript API

## Entry points

| Import | Runs on |
| --- | --- |
| `@farhnkrnapratma/pelers` | Node.js and Bun: native addon. Browsers (`browser` condition): fast WebAssembly build, loaded before your code runs |
| `/lazy` | Fast WebAssembly build, loaded on first use |
| `/small`, `/small/lazy` | Small WebAssembly build |
| `/classic`, `/classic/lazy` | Classic WebAssembly build (eight classic types and swimlanes) |
| `/global`, `/small/global`, `/classic/global` | Script-tag builds with the module embedded; set `globalThis.pelers` |

## Functions

```ts
render(source: string | ParsedDiagramModel, options?: RenderOptions): RenderResult
parse(text: string, options?: ParseOptions): ParsedDiagramModel
detectType(text: string): DiagramType | null
supports(text: string): boolean
mount(element: HTMLElement, text: string, options?: MountOptions): Mounted
enableZoom(element: HTMLElement, options?: ZoomOptions): Zoom
forgetTextWidths(): void
registered(type: DiagramType): boolean
register(...list: unknown[]): void
```

| Function | Does |
| --- | --- |
| `render` | Draws diagram source, or a model from `parse`, to SVG. Throws `PelersError` |
| `parse` | Checks the source and returns a model to render later. Throws `PelersError` |
| `detectType` | The type named by the first line, or `null` |
| `supports` | Whether this build can draw the text |
| `mount` | Renders into an element and keeps it up to date ([Browsers](../02-guides/02-browsers.md#mount)) |
| `enableZoom` | Adds pan and zoom to an SVG already in an element |
| `forgetTextWidths` | Clears cached text widths, for example after a web font loads |
| `registered` | Whether a type is available in the loaded build |
| `register` | Does nothing; kept for compatibility with Pele's API, where diagram types were registered one by one |

The `/lazy` entry points add:

```ts
load(type?: DiagramType | null): Promise<boolean>
renderAsync(text: string, options?: RenderOptions): Promise<RenderResult>
mountAsync(element: HTMLElement, text: string, options?: MountOptions): Promise<Mounted>
```

## Types

```ts
interface RenderResult {
  svg: string;
  width: number;
  height: number;
  links: { id: string; href: string; internal: boolean }[];
  type: DiagramType;
  mermaidType: MermaidType;
  title?: string;
}

interface ParsedDiagramModel {
  readonly type: DiagramType;
  readonly mermaidType: MermaidType;
  readonly title: string | null;
}

interface Mounted {
  readonly result: RenderResult | undefined;
  readonly source: string;
  readonly error: unknown;
  readonly zoom: Zoom | undefined;
  update(text: string, options?: MountOptions): void;
  refresh(): void;
  destroy(): void;
}

interface Zoom {
  readonly scale: number;
  readonly fit: number;
  zoomBy(factor: number): void;
  zoomTo(scale: number): void;
  reset(): void;
  refresh(): void;
  destroy(): void;
}
```

`DiagramType` is one of the 33 type names on the [Diagrams](../03-diagrams/README.md) page. `MermaidType` names the exact variant: `flowchart-v2` and `flowchart-elk` for flowcharts, `railroadEbnf`, `railroadAbnf` and `railroadPeg` for railroad notations, `classDiagram`, `stateDiagram`, and otherwise the type name. The options types are on [Render options](02-render-options.md), and `PelersError` on [Errors](03-errors.md).
