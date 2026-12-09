---
name: leo-qa-pre-launch-sweep
description: Use when a web app is about to launch or a release needs a pre-launch sweep across accessibility, performance, mobile, forms, states, motion, theming, content and marketing, fixing what a diff can fix and listing what needs a device or a human.
---

# Pre-launch sweep

Sweeps the whole app against a ship bar, fixes what a diff can fix, and hands the rest to a person with the exact check to run. It goes an inch deep on every lane; anything deeper goes to the owning skill. It does not redesign. Full posture, hard rules and output format: `references/sweep-method.md`.

## Posture
1. **Never declare ready from the desktop.** Sticky hover, input zoom, safe areas, the software keyboard, screen-reader order and frame drops do not reproduce in emulation. Say which checks ran from code and which need hardware.
2. **Fix, do not just report.** Most items are one declaration, one attribute or one meta tag. Apply the mechanical fixes; reserve the report for decisions and devices.
3. **No redesign during a ship check.** Fix defects; taste-level changes go on the human list.

## Workflow
1. **Recon:** stack, routes, styling system, which lanes apply (marketing only if marketing routes exist).
2. **Sweep:** one lane at a time, loading that lane's reference.
3. **Vet and prioritize:** drop false positives, order by what breaks in the first hour.
4. **Fix:** apply the diffs; keep each fix small and local.
5. **Report:** verdict, findings table, needs-a-device-or-human list, verification run.

## Lanes
| Lane | Load | Owning skill for deep fixes |
|---|---|---|
| Accessibility | `references/accessibility.md` | the `leo-product` module (eng-frontend-craft-rules), the `leo-product` module (design-color-rules) |
| Performance | `references/performance.md` | the `leo-product` module (eng-frontend-craft-rules) |
| Mobile | `references/mobile.md` | the `leo-product` module (eng-frontend-craft-rules) |
| Forms | `references/forms.md` | the `leo-product` module (eng-frontend-craft-rules) |
| Stability and states | `references/stability-and-states.md` | the `leo-product` module (design-visual-foundations-rules) |
| Motion | `references/motion.md` | the `leo-product` module (design-ui-motion-rules) |
| Theming | `references/theming.md` | the `leo-product` module (design-visual-foundations-rules), the `leo-product` module (design-color-rules) |
| Content and leftovers | `references/content-and-leftovers.md` | the `leo-product` module (design-typography-rules), the `leo-product` module (design-ui-copy-rules) |
| Marketing and SEO | `references/marketing.md` | the `leo-product` module (design-visual-foundations-rules) |

`references/baseline.md` holds the global meta tags and root CSS that resolve a dozen findings at once.

## Output
Four parts, all required: **Verdict**, **Findings tables** (fixed and open), **Needs a device or a human** (with the exact check), **Verification** (what ran). Use the exact format in `references/sweep-method.md`.

## Related
- One diff judged against a craft bar, report only: the `leo-product` module (design-reviewer-critique-review)'s code-review lens.
- Sign-off before shipping: `leo-qa-sign-off`.


## More references
- Hard values for the content and states lanes: `references/worst-case-data.md`. Severity scale, categories and per-page checklist: `references/issue-taxonomy.md`.

- Procedure for the worst-case pass (data safety, value map, states): `references/worst-case-method.md`.
