# Contributing to pelers

Everyone taking part in this project follows the [Code of Conduct](CODE_OF_CONDUCT.md).

## Setup

You need Rust (stable), [Bun](https://bun.sh) and Node.js 20 or newer. The WebAssembly builds also need the `wasm32-unknown-unknown` target, `wasm-bindgen` 0.2.130 and `wasm-opt`.

```sh
bun install    # JavaScript dependencies, commitlint and the git hooks
```

## Build and test

```sh
cargo test --locked                                      # core, oracle and golden tests
cargo clippy --all-targets --all-features --locked -- -D warnings
cargo fmt --check
cargo deny check
bun run build              # debug native addon: pelers.<platform>.node and index.native.js
bun run build:release      # profile-guided release addon (needs rustup's llvm-tools)
bun run build:wasm         # wasm/fast, wasm/small and dist/*.global.js
bun run test:bindings      # the JavaScript API against the addon, both WebAssembly builds and Pele
bun run test:native        # build:release, then test:bindings
bun run test:dom           # mount and zoom in a simulated DOM
bun run check              # Biome format and lint for the JavaScript sources
```

`build:release` builds an instrumented addon, renders the corpus with it and rebuilds with the collected profile. `bun run build:release --target <triple>` cross-compiles for another platform through `napi build --cross-compile`, which needs [zig](https://ziglang.org), and skips profile-guided optimization because the profile has to be collected on the target itself.

## Pele as the reference

pelers must render exactly what Pele 1.13.0 renders, with `pelers` names. The fixtures and golden SVGs are generated from Pele's source, checked out next to this repository (or wherever `PELE_DIR` points):

```sh
git clone --branch 1.13.0 https://github.com/obsidianmd/pele ../pele
bun scripts/gen-golden.mjs            # tests/golden from ../pele/tests/corpus
bun scripts/gen-fixtures-render.mjs   # and the other scripts/gen-fixtures-*.mjs
```

Regenerate them only when the reference version changes. `scripts/oracle.mjs` is the only place that maps Pele's names to pelers names. Rendering code must keep JavaScript number semantics (for example, `Math.round` rounds ties toward positive infinity), so do not use `f64::round` or hash-map iteration order there.

The benchmarks in `bench/` compare pelers with the official `pele` and `mermaid` npm packages. `bun bench/run.mjs` runs them and rewrites `bench/results.md`.

## Repository layout

```
src/                  the Rust core: parsing, layout and SVG for every diagram type
src/bindings/node.rs  the napi binding (feature `napi`)
src/bindings/wasm.rs  the WebAssembly binding (feature `wasm`)
src/bin/pelers.rs     the command-line renderer
src/tests/            oracle and golden tests, compiled only under cfg(test)
js/                   the JavaScript API shared by the native and WebAssembly builds
index.js, browser.js  package entries for Node.js and browsers
scripts/              build scripts, fixture generators and binding tests
tests/                golden SVGs, fixtures and DOM tests
bench/                benchmarks and differential fuzzing against pele and mermaid
website/              pelers.fkp.my.id, its own Bun project (see website/README.md)
```

## Submitting changes

- Branch from `develop` as `feature/<name>` or `bugfix/<name>`. The repository uses [git-flow-next](https://git-flow.sh/), and `main` only receives releases and hotfixes.
- Write commit messages in the [Conventional Commits](https://www.conventionalcommits.org) format and sign them off with `git commit -s`. The `commit-msg` hook and CI check both.
- Keep `cargo test`, clippy, `cargo fmt --check` and `bun run check` passing, and add a regression test with every fix.
- Do not write comments in code.

CI runs on CircleCI: `reuse lint`, formatting and lint, tests, the release gate tests (`bun test scripts/`), `cargo deny`, a secret scan and commitlint on every push. The test job also checks that the committed `index.native.js` and `index.native.d.ts` match what the build generates; when a change to the napi bindings or `@napi-rs/cli` changes them, commit the regenerated files.

## Releasing

Versions follow [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html), and a pre-release carries the day it was tagged: `X.Y.Z-(alpha|beta|rc).YYYYMMDD.N` (`-alpha.…` → `-beta.…` → `-rc.…` → `X.Y.Z`). Each release moves exactly one step: on the same day `N` goes up by one, and on a later day it starts again at 1. A final release tag must fall on a later calendar day (Asia/Jakarta) than the previous one, unless it is a hotfix: the tag message starts with `hotfix:` and the commit comes from a `hotfix/*` branch.

1. On a `release/X.Y.Z` branch, set `version` in `package.json` and `Cargo.toml` to `X.Y.Z`, run `cargo check` and `bun install` to update the lockfiles, regenerate `index.native.js` with `bun run build`, and move the `## [Unreleased]` entries of `CHANGELOG.md` under `## [X.Y.Z] - YYYY-MM-DD`, dated the day you tag. The changelog is written for people who use pelers, not copied from the commits.
2. Merge it into `main` and push the signed tag: `git tag -s vX.Y.Z -m "chore(release): X.Y.Z"`. `run release vX.Y.Z` runs the same check locally first.
3. The `release-gate` job checks the tag against these rules and its signature against `KEYS`. CircleCI then builds the native addon for the published platforms (Linux glibc, macOS and Windows, each x64 and arm64), checks that both versions match the tag, publishes the npm packages, and creates the GitHub release with that changelog section as its notes. Versions with a `-` are marked as pre-releases. A manual pipeline with `release-builds` set builds every other target as well, without publishing.

To draft the new `CHANGELOG.md` section, run `git cliff --unreleased --tag vX.Y.Z --with-tag-message "<one-paragraph summary>" --prepend CHANGELOG.md` ([git-cliff](https://git-cliff.org) 2.14.2, configured in `cliff.toml`). It sorts `feat`, `perf`, `revert` and `fix` commits under the Keep a Changelog headings. Edit the draft by hand, then update the `[Unreleased]` and new version links at the bottom, which git-cliff does not write. The `changelog` CI job drafts the same section on every push and stores it as the `changelog-preview.md` artifact.

## Reporting security issues

Do not open a public issue for a vulnerability. Report it privately through [GitHub's security advisories](https://github.com/farhnkrnapratma/pelers/security/advisories/new).
