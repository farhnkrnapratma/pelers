# Formal proofs

Machine-checked proofs, in [Lean 4](https://lean-lang.org/), about the security-critical kernels in
[`src/kernel`](../src/kernel). [Charon](https://github.com/AeneasVerif/charon) and
[Aeneas](https://github.com/AeneasVerif/aeneas) translate the Rust code into Lean, and the proofs are
about that translation. Production code calls the kernels directly, so the code that was proven is
the code that runs.

## What is proven

pelers turns diagram source, which may come from untrusted users, into SVG. Diagram styles
(`style`, `classDef`, `linkStyle` and the like) let that source pick CSS declarations for shapes,
lines and labels. The kernels in `src/kernel/style.rs` decide which values are kept, write the kept
declarations into a `style` attribute, escape attribute text and filter class names. Every rule
looks only at ASCII bytes, which never occur inside a multi-byte UTF-8 sequence, so the byte-level
kernels keep valid UTF-8 valid.

The kernel functions carry no comments, as the repository asks; this file is their documentation.

### The value filter (`unsafe_value`)

`Breaks` is the set `<`, `>`, `{`, `}`, `;` and `\`. `DeniedAt l i` holds when one of these
starts at byte `i`, in any ASCII case: `url` or `expression` followed by ASCII whitespace and `(`,
or `javascript:`, `@import`, `image-set` or `/*`.

- **`unsafe_value_spec`**: the filter rejects a value exactly when some byte is in `Breaks` or a
  denied pattern starts there.
- **`accepted_value_safe`**: a value the filter keeps has no byte in `Breaks` and no denied
  pattern anywhere, so it can neither end its declaration, open or close a block, end the
  attribute or a tag, nor load anything through the listed functions.
- **`accepted_value_no_semicolon`**: in particular, a kept value holds no `;`.

### Declarations (`push_declaration`)

- **`push_declaration_spec`**: the writer appends exactly `prop:value;`.
- **`declarations_split`**: when no property holds `;` and no value holds `;`, the written style
  splits at `;` into exactly the declarations that were written, in order, plus the empty piece
  after the last `;`.
- **`piece_unique`**: when no property holds `:`, each declaration splits at its first `:` into
  the property and the value that were written. Together with the two theorems above, a kept value
  can never add, remove or change a declaration.

### Property names (`is_shape_property`, `is_text_property`)

- **`is_shape_property_spec`** and **`is_text_property_spec`**: the kernel accepts exactly the
  names in `shapeNames` (`fill`, `stroke`, `opacity`, `rx` and the like) and `textNames`
  (`color`, `font-size`, `font-family` and the like).
- **`allowed_names_safe`**: no allowed name holds `:` or `;`, so the premises of
  `declarations_split` and `piece_unique` hold for every property `resolve_style` writes.

### Kept values (`reject_value`, `fold_value`, `has_invalid_xml`)

`fold` writes U+0085, U+00A0, U+1680, U+2000 to U+200A, U+2028, U+2029, U+202F, U+205F and
U+3000 as a space and `ſ` as `s`, so `url\u{3000}(` and `java\u{17f}cript:` cannot slip past the
ASCII patterns.

- **`fold_value_spec`**: `fold_value` writes exactly `fold` of its input.
- **`has_invalid_xml_spec`**: the check is true exactly when some byte is an ASCII character XML
  forbids or U+FFFE or U+FFFF starts there.
- **`reject_value_spec`**: `resolve_style` drops a value exactly when it is empty, the filter
  rejects it, it holds a character XML forbids, or the filter rejects its folded form.
- **`reject_value_safe`**: a value that is kept is not empty, holds no character XML forbids,
  and has no byte in `Breaks` and no denied pattern, both as written and after folding.

### Attribute escape (`escape_attribute`)

- **`escape_attribute_safe`**: the output is the input with U+FFFE, U+FFFF and the ASCII
  characters XML does not allow (controls other than tab, line feed and carriage return, and DEL)
  removed, and with each `&`, `<`, `>` and `"` replaced by `&amp;`, `&lt;`, `&gt;` and `&quot;`.
  It holds no `"`, `<` or `>`, so attribute text can never end the attribute or open a tag.

### Class names (`class_list`)

- **`class_list_safe`**: every byte of the output is `a-z`, `A-Z`, `0-9`, `_`, `-` or a space,
  so the result can only add whole class names to a `class` attribute.

Each kernel function also has its own spec lemma, with termination and no integer overflow. The
size theorems assume the input is a few times smaller than `usize::MAX` (for example
`6 * text.len() <= usize::MAX`, or `value.len() + 2 <= usize::MAX` for the value checks), which
every input that fits in memory is.

The proofs use no `sorry` or `admit`. They depend only on Lean's standard axioms (`propext`,
`Classical.choice`, `Quot.sound`); CI checks this with `Axioms.lean` against `axioms.expected`.

## What is not proven

- **The denylist itself.** The theorems say which patterns a kept value lacks, not that a value
  without them is harmless. That `url(`, `expression(`, `javascript:`, `@import`, `image-set` and
  comments are the CSS features worth refusing is a judgement, not a theorem.
- **The Unicode whitespace table.** `fold` turns U+0085, U+00A0, U+1680, U+2000 to U+200A,
  U+2028, U+2029, U+202F, U+205F and U+3000 into a space and `ſ` into `s`, the characters the old
  regular expression treated as `\s` and as `s`. That this table is exactly Unicode's `White_Space`
  is checked by a Rust test over every code point against `char::is_whitespace`, not proven.
- **Everything around the kernels.** Splitting a declaration at its first `:`, lowercasing and
  trimming the property, removing `!important` and trimming the value, the font size and weight
  parsing, `font_style` and the font family check, the mapping from `color` to `fill`, the order in
  which declarations are kept, and the fast path of `esc` that returns the text unchanged when
  nothing needs escaping.
- **How browsers read the result.** That CSS and SVG parsers split declarations at `;` and `:` and
  decode the entities as XML defines is an assumption.
- **The tools.** Charon, Aeneas, the Lean kernel and the Aeneas Lean library are trusted. A bug in
  the translation would make the Lean model differ from the Rust code.

## Versions

| Tool | Version |
| --- | --- |
| Lean | `leanprover/lean4:v4.36.0` (`lean-toolchain`) |
| Aeneas and its Lean library | commit `e70d34ee2348bcac07f69e6ae5b0c874781d2965` (tag `nightly-2026.12.24-e70d34e`) |
| Charon | commit `bea3fcc27f625ee05ffe2a1acd1d761e8d2f32b9` (the `charon-pin` of that Aeneas commit) |
| Mathlib | `v4.36.0`, through the Aeneas library (`lake-manifest.json`) |

## Checking the proofs

Install [elan](https://github.com/leanprover/elan), then:

```sh
cd proofs
lake exe cache get   # prebuilt Mathlib, about 7 GB; do not build it locally
lake build
lake env lean Axioms.lean | diff - axioms.expected
```

`run proofs` runs the same commands.

## Regenerating the translation

`Pelers/Types.lean` and `Pelers/Funs.lean` are generated: never edit them by hand. After a change to
`src/kernel`, rebuild them and fix the proofs:

```sh
nix build -o charon 'github:aeneasverif/aeneas/e70d34ee2348bcac07f69e6ae5b0c874781d2965#charon'
nix build -o aeneas 'github:aeneasverif/aeneas/e70d34ee2348bcac07f69e6ae5b0c874781d2965#aeneas'
PATH="$PWD/charon/bin:$PWD/aeneas/bin:$PATH" bun scripts/extract-proofs.ts
```

The Nix builds take about 40 minutes the first time, because there is no binary cache. Kernel
code has to stay inside the subset Aeneas translates: byte slices and `Vec`, `while` loops without
an early `return`, `break` or `continue`, and no closures, iterators, trait generics or `unsafe`.

## CI

Both jobs end early unless `src/kernel`, `proofs/` or `scripts/extract-proofs.ts` changed, so other
pushes do not pay for them.

- `proofs` downloads the prebuilt Mathlib, builds the proofs and compares the axioms. The Lean
  toolchain, the compressed Mathlib files and the built Aeneas library are kept in the CircleCI
  cache, so only the first run after a version change compiles Aeneas.
- `proofs-extract` regenerates the translation with the pinned tools and fails if it differs from
  the committed files. It builds Charon and Aeneas on every run (about 20 minutes): their Nix
  closure is about 12 GB, too large to cache.
