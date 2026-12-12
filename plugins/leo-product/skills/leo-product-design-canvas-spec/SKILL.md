---
name: leo-product-design-canvas-spec
description: Use when asked to leo-design a canvas component before any implementation - specify slots, props, responsive behavior, variants and edge cases as a consumable canvas spec. Outputs a leo-design document, never source code.
---

# Canvas component leo-design

Same layer as product-engineer (`Layer 3 — Product, Designer, Coder`). Part of the designer "hand" that product-engineer feeds; its review sub-skill `leo-product-design-reviewer-critique-review` is audited by the reviewer sidecar.

Produce a **canvas spec** that an implementation skill (`leo-product:leo-product-eng-react-component-rules`, `leo-product:leo-product-eng-app-routing-rules`) can build from.

## Output shape

Deliver a canvas document with these sections, in order:

1. **Slots** — the named content regions and what each accepts.
2. **Props** — each prop name, type, default and whether it changes layout.
3. **Responsive behavior** — how slots and props change at each breakpoint (mobile / tablet / desktop).
4. **Variants** — each variant name and the visual + behavioral difference it produces.
5. **Edge cases** — empty state, error state, loading state, disabled state, overflow behavior.
6. **Accessibility** — keyboard navigation, ARIA roles, focus order, contrast.

## Consent boundary

This skill writes leo-design documents only. It never edits application code. If the user wants the canvas spec turned into components, hand it to `leo-product:leo-product-eng-react-component-rules` (for React) or `leo-product:leo-product-eng-app-routing-rules` (for navigation). Never do both in the same turn unless the user asks.

## References

- `references/canvas-spec-template.md` — the fill-in template
- `references/component-token-conventions.md` — token naming rules shared with `leo-product:leo-product-eng-typescript-rules`
- `references/design-brief.md` — shaping a confirmed brief before drawing, when the request is sparse
- Capturing the current visual system as DESIGN.md: the `design-context` dependency


Exploring directions or variants before a spec: `references/direction-variants.md`.
