# Performance

Total render time over a 631-diagram corpus, compared with the official `pele` 1.13.0 and `mermaid` 12.3.0 packages (higher is faster):

| Runtime                    | vs Pele | vs Mermaid |
| -------------------------- | ------- | ---------- |
| Bun, native addon          | 2.4×    |            |
| Node.js, native addon      | 2.2×    |            |
| Chrome, WebAssembly fast   | 1.0×    | 265×       |
| Chrome, WebAssembly small  | 0.7×    | 180×       |

Per-diagram numbers and the method are in [`bench/results.md`](https://github.com/farhnkrnapratma/pelers/blob/main/bench/results.md).
