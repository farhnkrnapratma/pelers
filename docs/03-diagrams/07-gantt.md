# Gantt chart

Tasks on a timeline, with dependencies.

```mermaid
gantt
  title Release
  dateFormat YYYY-MM-DD
  section Build
  Code      :a, 2027-01-04, 5d
  Test      :after a, 3d
  section Ship
  Release   :milestone, 2027-01-12, 0d
```

| | |
| --- | --- |
| Header | `gantt` |
| `type` in the result | `gantt` |
| Cargo feature | `gantt`, also in `classic` |
| Classic npm build | yes |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/gantt.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.

## Notes

- The today marker uses the `now` option, or the current time when it is not set. Pass `now` for reproducible output.
- `todayMarker off` hides it.
