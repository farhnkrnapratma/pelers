# Mermaid compatibility

pelers reads Mermaid syntax and draws the same SVG as [Pele](https://github.com/obsidianmd/pele) 1.13.0 ([Differences from Pele](../05-differences-from-pele.md)). Pele aims at Mermaid's syntax with its own static, themeable look, so most Mermaid diagrams render unchanged. These are the places where Mermaid behaves differently.

## Diagram types

pelers draws the 33 types on the [Diagrams](../03-diagrams/README.md) page, including several Mermaid does not have. ZenUML is not supported, and is reported as `unsupported-diagram`.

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
