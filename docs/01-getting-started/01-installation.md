# Installation

## npm

```sh
npm install @farhnkrnapratma/pelers   # or: bun add, pnpm add
```

- **Node.js and Bun** load a prebuilt native addon, installed as an optional dependency for your platform. Nothing is compiled on install.
- **Browsers** load WebAssembly through the package's `browser` export condition.

| OS | Architectures |
| --- | --- |
| Linux | x64 and arm64 (glibc and musl), armv7, ppc64le, s390x, riscv64 |
| macOS | arm64, x64 |
| Windows | x64, arm64, ia32 |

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

## Versions

pelers is an alpha. The API follows Pele's and may change before 1.0, so pin an exact version. The npm package was called `pelers` before 1.0.0-alpha4; it is now `@farhnkrnapratma/pelers`, and versions restarted at 0.1.0-alpha.5.
