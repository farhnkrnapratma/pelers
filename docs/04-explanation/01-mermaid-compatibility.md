# Mermaid compatibility

pelers reads Mermaid syntax and draws it with its own static, themeable look, so most Mermaid diagrams render unchanged. This page explains the places where Mermaid behaves differently, and why. Read it when you move diagrams from Mermaid, or when a Mermaid setting seems to have no effect.

## Diagram types

pelers draws the 33 types on the [Diagrams](../03-reference/07-diagrams/README.md) page, including several Mermaid does not have. ZenUML is not supported, and is reported as `unsupported-diagram`.

## Themes and looks

The look comes from the `--pelers-*` CSS variables ([Theming](../02-guides/03-theming.md)), not from Mermaid themes. These are accepted but do not change the output:

- `theme` (`default`, `dark`, `forest`, …), and theme colours such as `themeVariables.primaryColor`;
- `look: handDrawn`;
- `layout: elk`, and the `flowchart-elk` header, which draw the same layout as `flowchart`.

Palette entries in `themeVariables` (such as `pie1`…) still set a diagram's series colours, and `style` and `classDef` lines still apply.

## Interaction

The SVG is static and runs no script.

- `click` lines with a URL become links, subject to the link rules in [Untrusted input](../02-guides/05-untrusted-input.md#links).
- `click` lines that name a JavaScript callback do not run anything. The node gets the class `clickable`, and the tooltip, if given, becomes its `<title>`. Nodes carry `data-id` with their id, so the page can attach its own handlers.

## Configuration

Frontmatter `config:` and `%%{init: …}%%` directives are read, as is the `config` render option. Layout settings that Pele implements, such as spacing, are honoured; settings for Mermaid's renderer itself, such as `securityLevel` or `htmlLabels`, have no effect, because pelers does not use HTML labels or run script.

## See also

- [Theme the SVG](../02-guides/03-theming.md): the CSS variables that replace Mermaid themes.
- [Render untrusted input](../02-guides/05-untrusted-input.md): how links and styles are checked.
- [Diagram types](../03-reference/07-diagrams/README.md): all 33 types.

---

[Index](../README.md) · Previous: [Explanation](README.md) · Next: [Performance](02-performance.md)
