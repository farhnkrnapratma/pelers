# Limits

| Option | Default | Checked | Error message |
| --- | --- | --- | --- |
| `limit` | 50,000 characters | Before parsing | `Diagram source is longer than the limit of N characters.` |
| `maxEdges` | 5,000 edges | While parsing | `Edge limit exceeded. The limit is N.` |
| `outputLimit` | 4,000,000 characters | After rendering | `Diagram output is longer than the limit of N characters.` |

All three throw a `PelersError` with the code `limit`. Set them per call in `render` (and `limit` and `maxEdges` in `parse`); the command-line tool uses the defaults.

Other bounds:

- Rendering is synchronous and single-threaded per diagram. `render_batch` in Rust and the command line spread many diagrams over threads.
- The browser builds are 0.60–1.5 MB gzip ([Browsers](../02-guides/02-browsers.md#builds)).
- Render times are on [Performance](../04-performance.md).
