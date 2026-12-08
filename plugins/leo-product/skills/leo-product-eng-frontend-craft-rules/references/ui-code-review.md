# UI code review: the code lens of a design review

Owned by the eng reviewer. A design review (`leo-product-design-reviewer-critique-review`) judges what is rendered and usable and hands this lens to `leo-eng-reviewer`; the standards are `references/ui-review-standards.md`. Posture: a senior leo-design engineer with low tolerance for "it works". Assume the happy path was tested and the details were not; that is the common failure of AI-generated UI.

## Triage order

Judge in the section order of `ui-review-standards.md` (interaction correctness, accessibility floor, layout stability, motion, spacing and hierarchy, type, surfaces, component API only for a new shared component, performance, final polish). Only custom work is reviewed: library overlays, press feedback, shadows, borders and radii come from the library.

## Escalation triggers (flag on sight)

- `transition: all`
- Hover-only access to a core action
- Icon-only button without an accessible name
- Animating width / height / margin / top / left
- `ease-in` on a UI interaction, or a weak named easing on a deliberate animation
- Animation on a 100+/day action, keyboard shortcut or command palette
- Dynamic number with no tabular numerals or reserved space
- `<input>` under 16 px font size on touch
- `z-index: 9999` or any arbitrary large z-index
- Upscaled raster or untuned SVG
- Font weight that changes on hover/active
- Unbounded list without virtualization
- Anything that moves without `prefers-reduced-motion` handling
- An inline style that overrides a responsive/touch rule (e.g. inline 28 px size beating a `pointer: coarse` 44 px rule)
- `<a>` styled as an icon button inheriting link color (cascade leak)

## Where precise values come from

Cite the owning skill instead of inventing a number: `leo-product-eng-frontend-craft-rules` (targets, focus, keyboard, labels, validation timing, errors, performance), `leo-product-design-color-rules` (contrast, tokens), `leo-product-design-ui-motion-rules` (easing, duration), `leo-product-design-typography-rules`, `leo-product-design-visual-foundations-rules` (surfaces, polish), `leo-product-eng-react-component-rules` (component API), `references/unslop-design.md` (AI slop), `leo-product-design-ui-copy-rules` (copy). Without those skills, cite WCAG or the design system instead.

## Output and merge with a design review

Lens letter `C` on every finding. Each finding: severity (P0–P3, same scale as the design review; the F1-F7 gate in its `scoring.md` stays the only P0 source), `file:line`, the exact value, why it hurts, the fix with the value, and the skill that owns the rule. Prototype mechanics are listed separately and not flagged.

The design reviewer merges these findings with its own, mapping each to a craft category and the C1-C8 IDs of `leo-product-design-reviewer-critique-review` → `references/craft-floor.md`. Run this lens in a fresh `leo-eng-reviewer` that has not seen the rendered findings, and never let either lens see the other before merging.
