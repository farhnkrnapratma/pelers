# Packet diagram

The fields of a network packet or binary format, by bit range.

```mermaid
packet
  title Header
  0-15: "Source port"
  16-31: "Destination port"
  32-63: "Sequence number"
```

| | |
| --- | --- |
| Header | `packet`, `packet-beta` |
| `type` in the result | `packet` |
| Cargo feature | `packet` |
| Classic npm build | no: `unsupported-diagram` |

## Syntax

[Mermaid's reference](https://mermaid.js.org/syntax/packet.html) describes the syntax in full. pelers accepts what Pele 1.13.0 accepts, so a rarely used construct can still fail with a `syntax` error.
