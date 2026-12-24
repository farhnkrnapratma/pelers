## Website

This folder is the Pelers website, its own Bun project (not a workspace of the root package). It has no version, tag or changelog of its own: commits follow the root repository's git-flow and commit rules, and `main` deploys it. Run every command below from `website/`.

## Code

- Pages live in `content/*.mdrs` with `title`, `description`, `section` and `order` front matter. `scripts/generate.ts` renders them into `src/lib/generated/pages.json`; never hand-edit generated files.
- Use docs-kit components (`@farhnkrnapratma/docs-ui`, `@mdrs/dom`, `@mdrs/editor`) before writing new ones. Fix shared problems in docs-kit, not here.
- Render untrusted SVG only after `isSafeSvg` from `@mdrs/dom/svgSafety.ts` accepts it.
- Follow MDN for HTML, CSS, Web API, security and accessibility practice. Every page must pass the axe scan in `e2e/` at both widths with no console errors, under the CSP in `vite.config.ts`.
- Coverage target is 99.999% of lines and functions for `src/lib` and `scripts` (`bun run coverage`); routes are covered by `e2e/`.
- Write no comments in code.

## Tasks

Common tasks live in `run.toml` and run with [`run`](https://github.com/farhnkrnapratma/easyutils) from easyutils: `run --list` shows them (for example `run check`, `run test`, `run fmt`). Each target wraps the matching `package.json` script or tool command, so the underlying command still works on its own.
