# Command line

The `pelers` command renders Mermaid files to SVG from a shell or a build script. This page lists its arguments, output and exit status.

```text
usage: pelers [--threads N] [--out DIR] [FILE|-]...
renders Mermaid diagrams to SVG; with no FILE or '-', reads one diagram from stdin
```

Install it with `cargo install pelers --version <version>` ([Installation](../01-getting-started/01-installation.md#command-line)).

| Argument | Effect |
| --- | --- |
| `FILE` | A file holding one diagram. Give as many as you like |
| `-` | Read one diagram from standard input; the default when no file is given |
| `--out DIR` | Write each diagram to `DIR/<file name without extension>.svg` (`diagram-<index>.svg` for standard input), creating `DIR` if needed |
| `--threads N` | Render on `N` threads; defaults to the number of CPUs |
| `-h`, `--help` | Print the usage |

Without `--out`, the SVGs are written to standard output in input order, each followed by a newline.

A diagram that fails prints `<file>: <message>` to standard error; the others are still written, and the exit status is 1. A file that cannot be read stops the command before anything is rendered. Any other argument is taken as a file name.

```sh
pelers --out build/diagrams docs/diagrams/*.mmd
```

The tool uses the default [render options](02-render-options.md) and [limits](04-limits.md).

## See also

- [Installation](../01-getting-started/01-installation.md#command-line): installing the command.
- [Limits](04-limits.md): the limits the command uses.

---

[Index](../README.md) · Previous: [Limits](04-limits.md) · Next: [Rust API](06-rust-api.md)
