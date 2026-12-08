---
name: leo-product-design-visual-foundations-rules
description: Use when designing or auditing how an interface looks - hierarchy, spacing, states, icons, shadows and borders, nested radii, dark-mode depth, finishing details, marketing pages - or when a screen looks off and needs a design audit.
---

# Visual foundations

Judgment for how an interface looks, as paired right and wrong decisions. This skill is a router: name what looks off, load one reference. Color and type have their own skills; motion is `leo-product-design-ui-motion-rules`.

## Core principles
- **Hierarchy before decoration.** One primary action per view; size, weight and contrast carry order, not extra boxes.
- **Space is the layout.** Group by proximity, keep a spacing scale, align by eye after the math.
- **Every control has every state.** Default, hover, focus, active, disabled, loading, error, empty. A missing state is a defect.
- **Depth is a system.** Shadows over borders for elevation; derive nested radii from the parent radius; dark mode flattens shadows to rings.
- **Finish is cheap and visible.** No layout shift, no font-weight change on hover, tabular numerals for changing numbers, real typographic characters.
- **Restraint.** A product screen with fewer effects reads as more confident than one with many.

## Which reference
| Symptom or task | Load |
|---|---|
| Looks off, needs an audit; hierarchy, spacing, layout, information architecture, interaction states, UI copy, common mistakes checklist | `references/foundations.md` |
| Choosing or drawing icons, empty-state or error illustrations | `references/icons-and-illustrations.md` |
| Cards, modals, dropdowns, elevation, borders vs shadows, nested radii, gradients, fades, image outlines, dark-mode surfaces | `references/surfaces.md` |
| Something feels unfinished: font smoothing, layout shift, hit areas, z-index scale, scrollbars, truncation, empty states, flash on refresh | `references/interface-polish.md` |
| Landing page, pricing, blog, docs site, changelog | `references/marketing-pages.md` |

## Related skills
- Color: `leo-product-design-color-rules`. Type: `leo-product-design-typography-rules`.
- Motion: `leo-product-design-ui-motion-rules`.
- Interaction patterns for forms and flows: `leo-product-design-ux-rules`.
- Copy: `leo-product-design-ui-copy-rules`.
- Removing the generic AI look: `references/unslop-design.md` in `leo-product-design-reviewer-critique-review`.
- Implementation rules (performance, touch, forms): `leo-product-eng-frontend-craft-rules`.

Use the project's own tokens and design system first; these references fill the gaps it does not decide. A choice the design system already made is not reopened here.
- Fixing a screen's structure (reading order, grouping, rhythm, density, adaptation): `references/layout-method.md`.
- Before editing UI (quality floor and refuse list): `leo-product-design-reviewer-critique-review` → `references/craft-floor.md`. App UI, tools, dashboards: `references/operate-surfaces.md`.
