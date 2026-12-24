# Use case diagram

Actors and the use cases they take part in.

```mermaid
usecase-beta
direction LR
actor Author
actor Reader
systemBoundary "Blog"
  Write("Write post")
  Read("Read post")
end
Author --> Write
Reader --> Read
```

| | |
| --- | --- |
| Header | `usecase-beta` |
| `type` in the result | `usecase` |
| Cargo feature | `usecase` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/usecase.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- A use case is declared by its id, optionally with a label: `Write("Write post")`, `Report[Generate report]` or a quoted name. `systemBoundary "…" … end` draws the system box.
