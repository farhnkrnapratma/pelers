# Ishikawa diagram

A fishbone diagram: the effect first, then the categories of causes and their causes, structured by indentation.

```mermaid
ishikawa-beta
    Slow page
    Network
        Large bundle
        No CDN
    Rendering
        Client-side diagrams
    Content
        Huge images
```

| | |
| --- | --- |
| Header | `ishikawa`, `ishikawa-beta` |
| `type` in the result | `ishikawa` |
| Cargo feature | `ishikawa` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/ishikawa.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
