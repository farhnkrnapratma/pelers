import { existsSync, readdirSync, readFileSync } from "node:fs";
import { join } from "node:path";
import assert from "node:assert/strict";
import { peleCore, peleDir, toPelers } from "./oracle.mjs";

process.env.TZ = "UTC";

const root = new URL("../", import.meta.url);
const read = (name) => readFileSync(new URL(name, root), "utf8");

const pkg = JSON.parse(read("package.json"));
assert.equal(pkg.exports["."].types, "./index.d.ts");

assert.equal(pkg.name, "@pelers/pelers");
assert.equal(pkg.napi.packageName, pkg.name);
const addons = [
  ...read("index.native.js").matchAll(/require\('([^'.][^']*)'\)/g),
].map((match) => match[1]);
assert.ok(
  addons.includes("@pelers/pelers-linux-x64-gnu"),
  "loader requires @pelers/pelers-<triple>",
);
for (const name of addons.filter(
  (name) => !["fs", "child_process"].includes(name),
))
  assert.match(
    name,
    /^@pelers\/pelers-[a-z0-9-]+(\/package\.json)?$/,
    `loader requires ${name}`,
  );

const dts = read("index.d.ts");
for (const name of [
  "parse",
  "render",
  "detectType",
  "supports",
  "register",
  "registered",
  "forgetTextWidths",
])
  assert.match(
    dts,
    new RegExp(`function ${name}\\(`),
    `index.d.ts declares ${name}`,
  );

if (!existsSync(new URL("index.native.js", root))) {
  console.log("index.native.js not built, skipping runtime checks");
  process.exit(0);
}

const pelers = await import(new URL("index.js", root));
const { PelersError, detectType, parse, render, supports } = pelers;

const flow = render("flowchart LR\n  A[Start] --> B[End]");
assert.match(flow.svg, /^<svg/);
assert.ok(flow.width > 0 && flow.height > 0);
assert.equal(flow.type, "flowchart");
assert.equal(flow.mermaidType, "flowchart-v2");
assert.deepEqual(flow.links, []);
assert.equal(detectType("graph TD\n  A-->B"), "flowchart");
assert.equal(detectType('---\ntitle: T\n---\npie\n  "a": 1'), "pie");
assert.equal(detectType("hello"), null);
assert.equal(supports("hello"), false);
assert.equal(supports("sequenceDiagram\n  A->>B: hi"), true);
assert.equal(pelers.registered("venn"), true);
const info = render("info showInfo");
assert.match(info.svg, />Pelers v[^<]+<\/text>/);
const model = parse("flowchart LR\n  A --> B", { maxEdges: 10 });
assert.equal(model.type, "flowchart");
assert.equal(model.mermaidType, "flowchart-v2");
assert.equal(render(model).svg, render("flowchart LR\n  A --> B").svg);
assert.equal(
  render('pie\n  "a": 1', Object.create({ fontSize: 20 })).svg,
  render('pie\n  "a": 1', { fontSize: 20 }).svg,
);
assert.throws(() => render(42), TypeError);
assert.throws(
  () => render("hello"),
  (error) =>
    error instanceof PelersError && error.code === "unsupported-diagram",
);
assert.throws(
  () => render("flowchart LR\n  A --> B", { outputLimit: 10 }),
  (error) =>
    error instanceof PelersError &&
    error.code === "limit" &&
    error.type === "flowchart",
);
const boom = () => {
  throw new Error("boom");
};
assert.throws(
  () => render("flowchart LR\n  A[fa:fa-car x]", { icons: boom }),
  /boom/,
);

const golden = new URL("tests/golden/", root);
const sources = readdirSync(golden, { recursive: true })
  .filter((name) => name.endsWith(".mmd"))
  .sort()
  .map((name) => readFileSync(new URL(name, golden), "utf8"));

const { bind } = await import(new URL("js/native.js", root));
const { napi } = await import(new URL("js/napi.js", root));
const engines = [];
for (const variant of ["fast", "small"]) {
  const wasmModule = new URL(`wasm/${variant}/pelers_bg.wasm`, root);
  if (!existsSync(wasmModule)) continue;
  const engine = await import(new URL(`wasm/${variant}/pelers.js`, root));
  engine.initSync({ module: readFileSync(wasmModule) });
  engines.push([
    variant,
    (source, options) => {
      bind(engine);
      try {
        return render(source, options);
      } finally {
        bind(napi);
      }
    },
  ]);
}

for (const [name, run] of engines) {
  assert.throws(
    () => run("flowchart LR\n  A[fa:fa-car x]", { icons: boom }),
    /boom/,
    name,
  );
  assert.throws(
    () => run("flowchart LR\n  A --> B", { measurer: { width: boom } }),
    /boom/,
    name,
  );
  assert.match(run("flowchart LR\n  A --> B").svg, /^<svg/, name);
}

const classicModule = new URL("wasm/classic/pelers_bg.wasm", root);
if (existsSync(classicModule)) {
  const classic = await import(new URL("wasm/classic/pelers.js", root));
  classic.initSync({ module: readFileSync(classicModule) });
  bind(classic);
  try {
    const fast = engines.find(([name]) => name === "fast")?.[1];
    for (const source of [
      "flowchart LR\n  A --> B",
      "sequenceDiagram\n  A->>B: hi",
      "classDiagram\n  A <|-- B",
      "stateDiagram-v2\n  [*] --> A",
      "erDiagram\n  A ||--o{ B : has",
      "gantt\n  dateFormat YYYY-MM-DD\n  task :a, 2024-01-01, 3d",
      'pie\n  "a" : 1',
      "mindmap\n  root\n    child",
    ]) {
      bind(classic);
      const drawn = render(source);
      if (fast) assert.equal(drawn.svg, fast(source).svg, source);
    }
    bind(classic);
    assert.throws(
      () => render("venn-beta\n  set A"),
      (error) =>
        error.code === "unsupported-diagram" &&
        /not included in this build/.test(error.message),
    );
  } finally {
    bind(napi);
  }
}

const pele = existsSync(join(peleDir, "src/index.ts"))
  ? await peleCore()
  : undefined;

const widths = {
  width: (text, size, style) => text.length * size * (style & 1 ? 0.62 : 0.55),
};
const OPTIONS = [
  {},
  { fontSize: 20, padding: 0 },
  { maxWidth: 320 },
  { maxWidth: 320, autoDirection: false },
  { directionBreakpoint: 2000, maxWidth: 900 },
  { responsive: false, idPrefix: "x" },
  { monospace: ["members", "attributes", "files", "messages"] },
  { fontFamily: "Inter", fontFamilyMono: "Fira Code" },
  { links: true, linkSchemes: ["https", "mailto"], linkRel: "" },
  { images: false, imageSchemes: ["https"] },
  { now: Date.UTC(2026, 0, 15, 10) },
  { now: new Date(Date.UTC(2031, 6, 4)) },
  {
    config: {
      theme: "dark",
      flowchart: { curve: "linear" },
      themeVariables: { pie1: "#123456" },
    },
  },
  { limit: 60 },
  { maxEdges: 2 },
  { outputLimit: 3000 },
  { measurer: widths },
  {
    icons: (name) =>
      name.startsWith("fa:")
        ? `<path d="M1 1" data-n="${name.length}"/>`
        : null,
    math: (tex, size) =>
      tex.includes("?")
        ? {
            html: "<span>m</span>",
            width: tex.length * size * 0.5,
            height: size * 1.2,
          }
        : {
            svg: '<path d="M0 0"/>',
            width: tex.length * size * 0.5,
            height: size * 1.2,
          },
  },
];

const outcome = (run) => {
  try {
    const { svg, width, height, links, type, mermaidType } = run();
    return { svg: toPelers(svg), width, height, links, type, mermaidType };
  } catch (error) {
    if (error instanceof TypeError || error instanceof ReferenceError)
      throw error;
    const { code, type, mermaidType, line, column, snippet } = error;
    return {
      error: toPelers(error.message),
      code,
      type,
      mermaidType,
      line,
      column,
      snippet,
    };
  }
};

let cases = 0;
const failures = [];
for (const [index, source] of sources.entries())
  for (const [set, given] of OPTIONS.entries()) {
    const options = { now: Date.UTC(2026, 10, 20, 9), ...given };
    const got = outcome(() => render(source, options));
    const checks = [
      ["pele", pele && (() => outcome(() => pele.render(source, options)))],
      ...engines.map(([name, run]) => [
        name,
        () => outcome(() => run(source, options)),
      ]),
    ];
    for (const [name, want] of checks) {
      if (!want) continue;
      cases += 1;
      try {
        assert.deepEqual(got, want());
      } catch {
        failures.push(
          `${name} source ${index} options ${set} (${got.type ?? got.code})`,
        );
      }
    }
  }
if (pele) {
  const source =
    "gantt\n  dateFormat YYYY-MM-DD HH:mm\n  axisFormat %d %H:%M\n  section A\n  Task :a1, 2024-03-09 22:00, 8h";
  const options = { now: Date.UTC(2024, 2, 10) };
  const zones = ["UTC", "America/New_York", "Asia/Jakarta", "UTC"];
  const seen = new Set();
  for (const zone of zones) {
    process.env.TZ = zone;
    const got = outcome(() => render(source, options));
    seen.add(got.svg);
    assert.deepEqual(
      got,
      outcome(() => pele.render(source, options)),
      zone,
    );
  }
  assert.equal(seen.size, 3, "the gantt check depends on the time zone");
  for (const [name, run] of engines)
    for (const zone of zones) {
      process.env.TZ = zone;
      assert.deepEqual(
        outcome(() => run(source, options)),
        outcome(() => pele.render(source, options)),
        `${name} ${zone}`,
      );
    }
  process.env.TZ = "UTC";
}

if (failures.length > 0) {
  const tally = {};
  for (const failure of failures) {
    const key = failure.replace(/ source \d+ /, " ");
    tally[key] = (tally[key] ?? 0) + 1;
  }
  console.log(tally);
}
assert.deepEqual(
  failures.slice(0, 20),
  [],
  `${failures.length} of ${cases} differ`,
);
console.log(
  `bindings ok (${cases} checks; pele ${pele ? "compared" : `skipped, no checkout at ${peleDir}`}; wasm ${engines.length > 0 ? engines.map(([name]) => name).join(", ") : "not built"})`,
);
