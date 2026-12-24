# Architecture diagram

Services and groups joined by edges on their sides.

```mermaid
architecture-beta
  group site(cloud)[Site]
  service web(server)[Web] in site
  service db(database)[Database] in site
  web:R --> L:db
```

| | |
| --- | --- |
| Header | `architecture-beta` |
| `type` in the result | `architecture` |
| Cargo feature | `architecture` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/architecture.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- Icons come from the built-in set or from the `icons` callback ([Render options](../06-reference/02-render-options.md#callbacks)).
