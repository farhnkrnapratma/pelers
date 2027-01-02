<!-- Title: Conventional Commits, e.g. `fix(parser): stop at nested fences`. See CONTRIBUTING.md. -->

## Summary

<!-- What changes and why. -->

Closes #

## Type of change

- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation
- [ ] Refactor, performance, tests, build or CI

## Checklist

- [ ] The title follows Conventional Commits, and every commit is signed off (`git commit -s`).
- [ ] `cargo test --locked`, clippy, `cargo fmt --check` and `bun run check` pass locally, and a fix adds a regression test.
- [ ] `reuse lint` passes: new files have license information.
- [ ] Documentation is updated where behavior changes.
- [ ] No secrets, credentials or personal data are added.

## Accessibility (changes to `website/`)

- [ ] Does not change `website/`.
- [ ] Works with the keyboard alone, with a visible and logical focus order.
- [ ] Controls and form fields have accessible names; errors are announced.
- [ ] Color is not the only way information is shown, and contrast meets WCAG AA.
- [ ] Respects `prefers-reduced-motion`.
- [ ] `bun run test:e2e` in `website/` passes (axe), and the change was checked with one screen reader.
