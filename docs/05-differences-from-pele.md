# Differences from Pele

pelers is a Rust port of [Pele](https://github.com/obsidianmd/pele) 1.13.0 by kepano (Obsidian). For all 33 diagram types it produces the same SVG as Pele on Pele's own test corpus, apart from these differences:

- Names use `pelers`: CSS classes are `pelers-*`, CSS variables are `--pelers-*` and the error class is `PelersError`.
- The `info` diagram shows the pelers version.
- xychart rounds tick values to 15 significant digits, which keeps floating-point noise such as `0.30000000000000004` out of axis labels.
