# Accessibility

The pelers website, [pelers.fkp.my.id](https://pelers.fkp.my.id), built from `website/`, aims to be usable by everyone, including people who use a keyboard only, screen readers, screen magnifiers, voice control or other assistive technology. The library and its output are not covered. This document states what we aim for, what we ask of contributors, and how to report a barrier.

## Goals

We aim to meet the [Web Content Accessibility Guidelines (WCAG) 2.2](https://www.w3.org/TR/WCAG22/) at level AA. This is a goal, not a claim of conformance. Our priorities are:

- **Keyboard:** every action works with the keyboard alone, with a visible and logical focus order.
- **Screen readers:** content uses semantic HTML and landmarks; controls have accessible names, roles and states.
- **Readable content:** sufficient contrast, text that reflows at 400% zoom, and color never the only signal.
- **Motion:** animation respects `prefers-reduced-motion`.
- **Language:** each page declares its language, including translated pages.
- **Diagrams:** a rendered diagram carries a title and a description when its Mermaid source sets `accTitle` and `accDescr`. In the playground, the rendered diagram is a labeled region that takes keyboard focus and scrolls with the arrow keys.

## Contributor expectations

Changes that affect the user interface must:

- pass the automated accessibility checks: `bun run test:e2e` in `website/` runs axe with the WCAG 2.0, 2.1 and 2.2 A and AA rules on every page (locally, not yet in CI);
- be tried once with the keyboard alone;
- be spot-checked with a screen reader when they add or change interactive elements;
- follow the accessibility checklist in the pull request template.

Content changes use real headings in order, real lists, descriptive link text, text alternatives for images, and captions or transcripts for audio and video.

## Reporting a barrier

Open an issue with the [accessibility template](../../issues/new?template=accessibility.yml), or email [contact@fkp.my.id](mailto:contact@fkp.my.id) if you prefer not to use GitHub. Tell us what you were trying to do, where, what happened, and which browser and assistive technology you used. You never need to share personal or medical information.

### Severity

| Severity | Meaning |
|---|---|
| Critical | A task cannot be completed at all. |
| Serious | A task can be completed only with great difficulty. |
| Moderate | A task is frustrating but can be completed. |
| Minor | An inconvenience. |

### How we respond

pelers is maintained by one person, so responses are best-effort. We aim to acknowledge a report within a week, to work on Critical and Serious barriers before other work, and to offer a workaround when we can. We ask the reporter to confirm a fix before closing the issue when possible.

## Supported environments

We aim to support the current versions of Firefox, Chrome, Edge and Safari on desktop, Safari on iOS and Chrome on Android, with common screen readers such as NVDA, JAWS, VoiceOver and TalkBack. We have not tested every combination, so please report any barrier you find.

## Known limitations

- A diagram without `accTitle` and `accDescr` has no text alternative as a whole: a screen reader finds the text labels inside it, but not how the parts connect.
- The axe checks run locally with `bun run test:e2e` in `website/`; CI does not run them yet.

## Ownership

The maintainer, Farhan Kurnia Pratama, is responsible for accessibility triage and for keeping this document current. Suggestions for this document are welcome as an issue or pull request.
