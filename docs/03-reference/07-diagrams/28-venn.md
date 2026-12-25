# Venn diagram

Sets and their overlaps.

**Prerequisites:** pelers [installed](../../01-getting-started/01-installation.md); the example is drawn with `render` ([Render diagrams](../../02-guides/01-rendering.md)).

```mermaid
venn-beta
  set A["Markdown"]
  set B["Directives"]
  union A,B["MDRS"]
```

Rendered with `render(source)`, the result reports:

```text
type: venn
mermaidType: venn
width: 343
height: 216
```

| | |
| --- | --- |
| Header | `venn-beta` |
| `type` in the result | `venn` |
| Cargo feature | `venn` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/venn.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## See also

- [Diagram types](README.md): all 33 types.
- [Render options](../02-render-options.md): options that apply to every type.
- [Playground](https://pelers.fkp.my.id/playground): try the example and change it.

---

[Index](../../README.md) · Previous: [Tree view](27-tree-view.md) · Next: [Cynefin framework](29-cynefin.md)
