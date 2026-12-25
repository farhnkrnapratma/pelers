# Installation

This page installs pelers for JavaScript (Node.js, Bun and browsers), for Rust, and as a command-line tool. Install only the ones you need.

## Prerequisites

- For JavaScript: Node.js 20 or later, or Bun 1.5 or later, and npm, pnpm or Bun.
- For Rust and the command line: Rust 1.85 or later with Cargo.

## npm

```sh
npm install @farhnkrnapratma/pelers   # or: bun add, pnpm add
```

- **Node.js and Bun** load a prebuilt native addon, installed as an optional dependency for your platform. Nothing is compiled on install.
- **Browsers** load WebAssembly through the package's `browser` export condition.

| OS | Architectures |
| --- | --- |
| Linux (glibc) | x64, arm64 |
| macOS | arm64, x64 |
| Windows | x64, arm64 |

The package includes TypeScript types. It has three WebAssembly builds for browsers, described in [Browsers](../02-guides/02-browsers.md).

## Rust

```sh
cargo add pelers
```

Every diagram type is a Cargo feature, all on by default ([Rust](../02-guides/04-rust.md)).

## Command line

```sh
cargo install pelers --version <version>
```

pelers is a pre-release, and `cargo install` only installs a pre-release when you name the version: replace `<version>` with the latest one on [crates.io](https://crates.io/crates/pelers). `cargo add` and `npm install` pick the newest pre-release on their own.

## Check the installation

```sh
node -e 'import("@farhnkrnapratma/pelers").then(p => console.log(p.detectType("flowchart LR\n  A --> B")))'
```

Output:

```text
flowchart
```

## Versions

pelers is an alpha: the API may change from one release to the next, so pin an exact version, such as `0.1.0-alpha.1`.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `cargo install pelers` finds nothing | `cargo install` only installs a pre-release when you name the version: `cargo install pelers --version 0.1.0-alpha.1` |
| `Cannot find module '@farhnkrnapratma/pelers-<platform>'` | Your package manager skipped optional dependencies. Install again without `--no-optional` (npm) or `--omit=optional` |
| `Cannot find native binding` on a platform that is not in the table, such as Alpine Linux (musl) or 32-bit ARM | There is no native addon for it, and Node.js and Bun do not fall back to WebAssembly. Use the Rust crate or the `pelers` command, which build from source, or render in a browser with the WebAssembly build |

## Next steps

- [Quick start](02-quick-start.md): render a first diagram.

---

[Index](../README.md) · Previous: [Getting started](README.md) · Next: [Quick start](02-quick-start.md)
