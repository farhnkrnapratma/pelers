# Performance

pelers renders with compiled Rust: a native addon on the server and WebAssembly in the browser. This page gives the measured render times, so you can judge whether rendering on every request, at build time or in the browser suits your site.

Total render time over a 631-diagram corpus, compared with the official `pele` 1.13.0 and `mermaid` 12.3.0 packages (higher is faster):

| Runtime                    | vs Pele | vs Mermaid |
| -------------------------- | ------- | ---------- |
| Bun, native addon          | 2.4×    |            |
| Node.js, native addon      | 2.2×    |            |
| Chrome, WebAssembly fast   | 1.0×    | 265×       |
| Chrome, WebAssembly small  | 0.7×    | 180×       |

Per-diagram numbers and the method are in [`bench/results.md`](https://github.com/farhnkrnapratma/pelers/blob/main/bench/results.md).

## What the numbers mean for you

- **On a server**, the native addon is the fastest option; rendering on each request is practical for typical diagrams. For untrusted input, cap the size with the [limits](../03-reference/04-limits.md).
- **In a browser**, the fast build renders about as fast as Pele does and over 200 times faster than Mermaid. The small build trades some speed for a smaller download ([builds](../02-guides/02-browsers.md#builds)).
- Rendering is synchronous. Many diagrams at once are faster with the Rust `render_batch` or the command line, which spread work over threads.

## See also

- [Use pelers in a browser](../02-guides/02-browsers.md): choose between the fast, small and classic builds.
- [Command line](../03-reference/05-command-line.md): render many files on several threads.

---

[Index](../README.md) · Previous: [Mermaid compatibility](01-mermaid-compatibility.md)
