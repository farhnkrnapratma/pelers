# Pelers website

The source of [pelers.fkp.my.id](https://pelers.fkp.my.id): the Pelers documentation and a playground that renders Mermaid diagrams to SVG as you type with the Pelers WebAssembly build. Use this page to run the site on your machine, change its pages, test it and deploy it.

The site is a static SvelteKit app built with [docs-kit](https://github.com/farhnkrnapratma/docs-kit) and served by Cloudflare Workers. It is its own Bun project inside this repository: it has its own `package.json` and `bun.lock`, and it is not part of the published package. It has no version of its own; `main` is what runs at pelers.fkp.my.id.

## Prerequisites

- [Bun](https://bun.sh) 1.5 or later.
- For the end-to-end tests: Playwright's Chromium (`bunx playwright install chromium`).
- For deploying: Node.js 22.18 or later and access to the Cloudflare account that owns the `pelers-website` Worker.

Run every command on this page from the `website/` folder.

## Run the site locally

1. Install the dependencies. This uses the versions pinned in `bun.lock`:

   ```sh
   bun install --frozen-lockfile
   ```

2. Start the development server. It first renders the pages in `content/` to `src/lib/generated/pages.json`, then starts Vite:

   ```sh
   bun run dev
   ```

   Output:

   ```text
   $ bun scripts/generate.ts
   generated 5 pages

     VITE v8.4.5  ready in 5177 ms

     ➜  Local:   http://localhost:5173/
   ```

3. Open the `Local` address. Pages are generated once at start, so restart `bun run dev` after you edit a file in `content/`.

## Change a page

The pages are [MDRS](https://github.com/farhnkrnapratma/mdrs) files in `content/`:

| Path | Becomes |
| --- | --- |
| `content/home.mdrs` | the home page, `/` |
| `content/docs/<name>.mdrs` | `/docs/<name>`; today `api`, `compatibility`, `security` and `theming` |
| `content/playground.mmd` (the starting diagram) and `content/samples.json` (the sample menu) | the playground's starting content |

Each page starts with front matter: `title` is required, `description` is an optional one-line summary, and `section` and `order` place it in the navigation (lower `order` first). `scripts/generate.ts` fails on a page without a title, so a broken page stops the build instead of reaching the site. Never edit `src/lib/generated/`; it is rewritten on every run.

## Check and test

| Command | What it does |
| --- | --- |
| `bun run check` | Biome, then `svelte-check` |
| `bun run coverage` | Unit tests for `src/lib` and `scripts`; fails below 99.999% of lines and functions |
| `bun run build` | Builds the static site into `dist/` |
| `bun run test:e2e` | Serves `dist/` and runs Playwright on every page, at desktop and Pixel 7 sizes |

Run them in this order before you open a pull request:

```sh
bun run check
bun run coverage
bun run build
bun run test:e2e
```

The last line of `bun run coverage`:

```text
7 files, lines 153/153 (100.000%), functions 26/26 (100.000%)
```

The end of `bun run build`:

```text
Wrote site to "dist"
✔ done
```

`bun run test:e2e` checks each page with axe (no accessibility violations) and fails on any console error, under the site's Content Security Policy. The end of a passing run:

```text
  ✓  [mobile] › e2e/site.spec.ts › the playground renders as you type, shares links and refuses unsafe SVG

  16 passed
```

CircleCI runs the same jobs (`website-check` and `website-e2e`) on every push that changes `website/`, and skips them otherwise.

## Deploy

`cloudflare.config.ts` names the Worker (`pelers-website`) and its domain (pelers.fkp.my.id).

CircleCI deploys the site for you. On `main`, the `website-deploy` job runs after `website-check` and `website-e2e` pass, and only when the last commit changed `website/`. It builds the site and runs `npx -y cf@1.3.0 deploy dist` with `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID` from the `website-deploy` context.

To deploy by hand, for example to fix the live site while CI is down, run this from `main`:

```sh
cf auth login
bun run build
bun run deploy
```

`bun run deploy` runs `cf deploy dist`, which uploads `dist/` as the Worker's static assets. `cf auth login` is needed once per machine; check it with `cf auth whoami`.

## Troubleshooting

| Problem | Fix |
| --- | --- |
| `bun run test:e2e` tests an old build or another app | Outside CI the tests reuse a server already running on port 4173. Stop it, run `bun run build`, then run the tests again |
| Playwright says a browser executable does not exist | Run `bunx playwright install chromium` |
| An edit in `content/` does not show up in `bun run dev` | Restart the development server; pages are generated at start |
| `bun install --frozen-lockfile` fails with `lockfile had changes` | `package.json` and `bun.lock` disagree. Run `bun install`, then commit both files |

## See also

- [`CONTRIBUTING.md`](../CONTRIBUTING.md): commit rules and branches for the whole repository.
- [docs-kit](https://github.com/farhnkrnapratma/docs-kit): the layout, editor and components this site uses.
