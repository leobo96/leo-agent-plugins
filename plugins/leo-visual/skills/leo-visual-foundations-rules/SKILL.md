---
name: leo-visual-foundations-rules
description: Use when designing or auditing how a surface looks - hierarchy, spacing, icons, shadows and borders, nested radii, dark-mode depth, finishing details - or when a screen or page looks off and needs a visual audit. The foundations shared by UI, web and slide design.
---

# Visual foundations

Judgment for how a surface looks, as paired right and wrong decisions. This skill is a router: name what looks off, load one reference. Color and type have their own skills (`leo-visual-color-rules`, `leo-visual-typography-rules`); UI motion and interaction patterns stay with the product team.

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

## Related skills
- Color: `leo-visual-color-rules`. Type: `leo-visual-typography-rules`.
- Web design (landing, pricing, docs, blog, portfolio) is reached through the `web-design` dependency.
- UI design (forms, flows, operate surfaces, interface polish, motion, UI copy) is reached through the `designer` dependency.

Use the project's own tokens and design system first; these references fill the gaps it does not decide. A choice the design system already made is not reopened here.
- Fixing a screen's structure (reading order, grouping, rhythm, density, adaptation): `references/layout-method.md`.
