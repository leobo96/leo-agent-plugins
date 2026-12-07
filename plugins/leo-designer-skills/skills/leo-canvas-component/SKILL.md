---
name: leo-canvas-component
description: Use when asked to design a canvas component before any implementation - specify slots, props, responsive behavior, variants and edge cases as a consumable canvas spec. Outputs a design document, never source code.
---

# Canvas component design

Produce a **canvas spec** that an implementation skill (`leo-coder-frontend-skills:leo-react-components`, `leo-coder-frontend-skills:leo-routing`) can build from. The spec is the contract; the implementation is a separate skill's job.

## Output shape

Deliver a canvas document with these sections, in order:

1. **Slots** — the named content regions and what each accepts.
2. **Props** — each prop name, type, default and whether it changes layout.
3. **Responsive behavior** — how slots and props change at each breakpoint (mobile / tablet / desktop).
4. **Variants** — each variant name and the visual + behavioral difference it produces.
5. **Edge cases** — empty state, error state, loading state, disabled state, overflow behavior.
6. **Accessibility** — keyboard navigation, ARIA roles, focus order, contrast.

## Consent boundary

This skill writes design documents only. It never edits application code. If the user wants the canvas spec turned into components, hand it to `leo-coder-frontend-skills:leo-react-components` (for React) or `leo-coder-frontend-skills:leo-routing` (for navigation). Never do both in the same turn unless the user asks.

## References

- `references/canvas-spec-template.md` — the fill-in template
- `references/component-token-conventions.md` — token naming rules shared with `leo-common-skills:leo-typescript-core`
