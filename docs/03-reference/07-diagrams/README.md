# Diagrams

pelers draws 33 diagram types. The first line of the source (after any frontmatter or `%%{init}%%` directive) names the type; `detectType(text)` returns it, and `supports(text)` tells whether this build can draw it.

| Diagram | Header | Cargo feature | Classic build |
| --- | --- | --- | --- |
| [Flowchart](01-flowchart.md) | `flowchart`, `graph`, `flowchart-elk` | `flowchart` | yes |
| [Sequence diagram](02-sequence.md) | `sequenceDiagram` | `sequence` | yes |
| [Class diagram](03-class.md) | `classDiagram` | `class` | yes |
| [State diagram](04-state.md) | `stateDiagram`, `stateDiagram-v2` | `state` | yes |
| [Entity relationship diagram](05-er.md) | `erDiagram` | `er` | yes |
| [Pie chart](06-pie.md) | `pie` | `pie` | yes |
| [Gantt chart](07-gantt.md) | `gantt` | `gantt` | yes |
| [Git graph](08-git-graph.md) | `gitGraph` | `git` | no |
| [Mindmap](09-mindmap.md) | `mindmap` | `mindmap` | yes |
| [Timeline](10-timeline.md) | `timeline` | `timeline` | no |
| [User journey](11-journey.md) | `journey` | `journey` | no |
| [XY chart](12-xychart.md) | `xychart`, `xychart-beta` | `xychart` | no |
| [Quadrant chart](13-quadrant-chart.md) | `quadrantChart` | `quadrant` | no |
| [Requirement diagram](14-requirement.md) | `requirementDiagram` | `requirement` | no |
| [C4 diagram](15-c4.md) | `C4Context`, `C4Container`, `C4Component`, `C4Dynamic`, `C4Deployment` | `c4` | no |
| [Sankey diagram](16-sankey.md) | `sankey`, `sankey-beta` | `sankey` | no |
| [Block diagram](17-block.md) | `block`, `block-beta` | `block` | no |
| [Packet diagram](18-packet.md) | `packet`, `packet-beta` | `packet` | no |
| [Kanban board](19-kanban.md) | `kanban` | `kanban` | no |
| [Architecture diagram](20-architecture.md) | `architecture-beta` | `architecture` | no |
| [Radar chart](21-radar.md) | `radar-beta` | `radar` | no |
| [Treemap](22-treemap.md) | `treemap`, `treemap-beta` | `treemap` | no |
| [Info](23-info.md) | `info` | `info` | no |
| [Agent flow](24-agentflow.md) | `agentflow-beta` | `agentflow` | no |
| [Use case diagram](25-usecase.md) | `usecase-beta` | `usecase` | no |
| [Railroad diagram](26-railroad.md) | `railroad-beta`, `railroad-ebnf-beta`, `railroad-abnf-beta`, `railroad-peg-beta` | `railroad` | no |
| [Tree view](27-tree-view.md) | `treeView-beta` | `treeview` | no |
| [Venn diagram](28-venn.md) | `venn-beta` | `venn` | no |
| [Cynefin framework](29-cynefin.md) | `cynefin-beta` | `cynefin` | no |
| [Wardley map](30-wardley.md) | `wardley-beta` | `wardley` | no |
| [Swimlane](31-swimlane.md) | `swimlane-beta` | `flowchart` | yes |
| [Ishikawa diagram](32-ishikawa.md) | `ishikawa`, `ishikawa-beta` | `ishikawa` | no |
| [Event modeling](33-event-modeling.md) | `eventmodeling` | `eventmodeling` | no |

Every type is drawn by every npm build except the classic one, which only has the eight classic Mermaid types (and swimlanes, which are part of the flowchart feature). In Rust, each type is a Cargo feature, all on by default ([Rust](../../02-guides/04-rust.md)). A type that is detected but not built in fails with the error code `unsupported-diagram`.

Each page has a working example, and the size it renders to with the default options.

---

[Index](../../README.md) · Previous: [Rust API](../06-rust-api.md) · Next: [Flowchart](01-flowchart.md)
