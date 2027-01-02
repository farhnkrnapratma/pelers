# pelers documentation

pelers turns [Mermaid](https://mermaid.js.org) diagram source into themeable SVG without a browser, a DOM or headless Chrome. It runs as a native addon in Node.js and Bun, as WebAssembly in browsers, as a Rust library and as a command-line tool. A browser playground lives at [pelers.fkp.my.id](https://pelers.fkp.my.id/playground).

New to pelers? Start with [Installation](01-getting-started/01-installation.md) and the [Quick start](01-getting-started/02-quick-start.md), then come back to this table when you need one answer.

## Every page

| Page | Use this when |
| --- | --- |
| **Getting started** | |
| [Getting started](01-getting-started/README.md) | You want to know where to begin |
| [Installation](01-getting-started/01-installation.md) | You are adding pelers to a JavaScript project, a Rust project, or your command line |
| [Quick start](01-getting-started/02-quick-start.md) | You want a first diagram as an SVG file, in a browser, in Rust or on the command line |
| **Guides** | |
| [Guides overview](02-guides/README.md) | You have a task and want the page for it |
| [Render diagrams](02-guides/01-rendering.md) | You render on a server or in a build: options, sizing, fonts, several diagrams on one page |
| [Use pelers in a browser](02-guides/02-browsers.md) | You pick a WebAssembly build, load it on demand, or mount diagrams with zoom |
| [Theme the SVG](02-guides/03-theming.md) | You want diagrams to match your page, including dark mode |
| [Use the Rust crate](02-guides/04-rust.md) | You render from Rust, choose diagram types with Cargo features, or render in batches |
| [Render untrusted input](02-guides/05-untrusted-input.md) | Your readers or authors write the diagrams |
| **Reference** | |
| [Reference overview](03-reference/README.md) | You need the exact name, type or default of something |
| [JavaScript API](03-reference/01-javascript-api.md) | You need a function, its signature or a result type |
| [Render options](03-reference/02-render-options.md) | You need an option of `render`, `parse` or `mount` |
| [Errors](03-reference/03-errors.md) | `render` threw and you want to know why |
| [Limits](03-reference/04-limits.md) | You hit a size or edge limit |
| [Command line](03-reference/05-command-line.md) | You run the `pelers` command |
| [Rust API](03-reference/06-rust-api.md) | You need a Rust type or function |
| [Diagram types](03-reference/07-diagrams/README.md) | You want the list of all 33 types, their headers and Cargo features |
| [Flowchart](03-reference/07-diagrams/01-flowchart.md) | You draw a flowchart: its header, an example and notes |
| [Sequence diagram](03-reference/07-diagrams/02-sequence.md) | You draw a sequence diagram: its header, an example and notes |
| [Class diagram](03-reference/07-diagrams/03-class.md) | You draw a class diagram: its header, an example and notes |
| [State diagram](03-reference/07-diagrams/04-state.md) | You draw a state diagram: its header, an example and notes |
| [Entity relationship diagram](03-reference/07-diagrams/05-er.md) | You draw an entity relationship diagram: its header, an example and notes |
| [Pie chart](03-reference/07-diagrams/06-pie.md) | You draw a pie chart: its header, an example and notes |
| [Gantt chart](03-reference/07-diagrams/07-gantt.md) | You draw a gantt chart: its header, an example and notes |
| [Git graph](03-reference/07-diagrams/08-git-graph.md) | You draw a git graph: its header, an example and notes |
| [Mindmap](03-reference/07-diagrams/09-mindmap.md) | You draw a mindmap: its header, an example and notes |
| [Timeline](03-reference/07-diagrams/10-timeline.md) | You draw a timeline: its header, an example and notes |
| [User journey](03-reference/07-diagrams/11-journey.md) | You draw a user journey: its header, an example and notes |
| [XY chart](03-reference/07-diagrams/12-xychart.md) | You draw an XY chart: its header, an example and notes |
| [Quadrant chart](03-reference/07-diagrams/13-quadrant-chart.md) | You draw a quadrant chart: its header, an example and notes |
| [Requirement diagram](03-reference/07-diagrams/14-requirement.md) | You draw a requirement diagram: its header, an example and notes |
| [C4 diagram](03-reference/07-diagrams/15-c4.md) | You draw a C4 diagram: its header, an example and notes |
| [Sankey diagram](03-reference/07-diagrams/16-sankey.md) | You draw a sankey diagram: its header, an example and notes |
| [Block diagram](03-reference/07-diagrams/17-block.md) | You draw a block diagram: its header, an example and notes |
| [Packet diagram](03-reference/07-diagrams/18-packet.md) | You draw a packet diagram: its header, an example and notes |
| [Kanban board](03-reference/07-diagrams/19-kanban.md) | You draw a kanban board: its header, an example and notes |
| [Architecture diagram](03-reference/07-diagrams/20-architecture.md) | You draw an architecture diagram: its header, an example and notes |
| [Radar chart](03-reference/07-diagrams/21-radar.md) | You draw a radar chart: its header, an example and notes |
| [Treemap](03-reference/07-diagrams/22-treemap.md) | You draw a treemap: its header, an example and notes |
| [Info](03-reference/07-diagrams/23-info.md) | You want the `info` diagram: its header, an example and notes |
| [Agent flow](03-reference/07-diagrams/24-agentflow.md) | You draw an agent flow: its header, an example and notes |
| [Use case diagram](03-reference/07-diagrams/25-usecase.md) | You draw a use case diagram: its header, an example and notes |
| [Railroad diagram](03-reference/07-diagrams/26-railroad.md) | You draw a railroad diagram: its header, an example and notes |
| [Tree view](03-reference/07-diagrams/27-tree-view.md) | You draw a tree view: its header, an example and notes |
| [Venn diagram](03-reference/07-diagrams/28-venn.md) | You draw a venn diagram: its header, an example and notes |
| [Cynefin framework](03-reference/07-diagrams/29-cynefin.md) | You draw a cynefin framework: its header, an example and notes |
| [Wardley map](03-reference/07-diagrams/30-wardley.md) | You draw a wardley map: its header, an example and notes |
| [Swimlane](03-reference/07-diagrams/31-swimlane.md) | You draw a swimlane: its header, an example and notes |
| [Ishikawa diagram](03-reference/07-diagrams/32-ishikawa.md) | You draw an ishikawa diagram: its header, an example and notes |
| [Event modeling](03-reference/07-diagrams/33-event-modeling.md) | You draw an event modeling diagram: its header, an example and notes |
| **Explanation** | |
| [Explanation overview](04-explanation/README.md) | You want to understand how pelers relates to Mermaid and how fast it is |
| [Mermaid compatibility](04-explanation/01-mermaid-compatibility.md) | A Mermaid feature behaves differently, or you are moving from Mermaid |
| [Performance](04-explanation/02-performance.md) | You want render times and how they were measured |

## Words used on these pages

| Word | Meaning |
| --- | --- |
| Source | The Mermaid text of one diagram, starting with a header such as `flowchart LR` |
| Header | The first line of the source, which names the diagram type |
| Model | What `parse` returns: checked source that `render` can draw several times |
| Build | One of the WebAssembly bundles for browsers: fast, small or classic |
| Mount | Render into a page element and keep it up to date with `mount` |
