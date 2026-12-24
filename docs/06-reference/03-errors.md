# Errors

`render` and `parse` throw a `PelersError` (a subclass of `Error`) when they cannot draw the source:

```ts
import { PelersError, render } from "@farhnkrnapratma/pelers";

try {
  render("flowchart LR\n  A-->");
} catch (error) {
  if (error instanceof PelersError) {
    console.log(error.code, error.line, error.column); // "syntax" 2 6
    console.log(error.snippet); // " A-->\n-----^"
  }
}
```

| Field | Value |
| --- | --- |
| `message` | What went wrong, in Mermaid's wording where Mermaid has one (`Parse error on line 2: …`) |
| `code` | One of the codes below |
| `type` | The diagram type, or `null` when none was detected |
| `mermaidType` | The exact Mermaid variant, or `null` |
| `line`, `column` | Where the problem is, counted from 1; `0` when it has no position |
| `snippet` | The source line with a `^` under the column, or empty |

## Codes

| Code | Thrown when | Example |
| --- | --- | --- |
| `unsupported-diagram` | No diagram type is detected, or this build does not include the type (the classic build, or a Rust build without its feature) | `No diagram type detected for the given text.` |
| `syntax` | The source does not parse | `Parse error on line 2: …` |
| `semantic` | The source parses but describes something that cannot be drawn, such as a reference to an undefined element | |
| `limit` | The source, the output or the edge count is over a [limit](04-limits.md) | `Edge limit exceeded. The limit is 5.` |

`mount` does not throw: it shows the message in the element and passes the error to `onError`.

In Rust the same information is in `pelers::PelersError`, with `code: PelersErrorCode` (`UnsupportedDiagram`, `Syntax`, `Semantic`, `Limit`) and `diagram_type`/`mermaid_type` as `Option<String>`.
