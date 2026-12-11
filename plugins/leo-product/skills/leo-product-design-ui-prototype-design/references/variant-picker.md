# Prototyping Interfaces

Take one described piece of UI (a toast, the pricing card, an onboarding flow), build several genuinely different versions behind a live picker the user flips at full size, then write down what they picked and rejected and delete the prototype.

This belongs to exploration: a rough description and a decision nobody has made yet. If the user has decided, build one thing. It does not review existing UI (`leo-product-design-reviewer-critique-review`) or polish a finished component (`leo-product-design-visual-foundations-rules`).

## Posture and hard rules

The value is **divergence**: three tints of one idea teach nothing. Each variant is a direction you could defend shipping on its own, and divergence is no excuse for a sloppy variant (a good direction rejected for ugly type teaches nothing). Phase 3 loads the sibling skills that own each craft dimension before any variant code is written.

1. **Never touch production code during exploration.** Prototypes live in a throwaway directory imported by nothing. The only exception is the in-place branch (Phase 5): the variants stay outside the real component and it gets one marked mount block at the call site, reverted in Phase 7. Integration happens only in Phase 7, only for the picked variant.
2. **Real materials, worst content.** Real fonts, tokens and components, filled with the content that breaks it: the longest real name, the two-line title, forty rows, the empty state.
3. **Variants diverge on a named axis** (layout, density, personality, motion, interaction model); state each axis in a phrase before building. Sharing the project's tokens is not convergence.
4. **Every variant fully works:** real interactions, motion and states; no dead buttons or lorem ipsum.
5. **The picker is chrome, not a contestant.** Copy its markup, styles and behavior verbatim from [variant-picker-harness.md](variant-picker-harness.md); its look never adapts to the project.
6. **The output is a decision, not code:** chosen values and rejected options written down (Phase 7), then the surface deleted.

## Workflow

**Phase 1, scope.** One thing per run. If the description spans several components ("the dashboard"), pick the highest-leverage piece, say which and why, and offer the rest as follow-up runs. Restate the brief in one sentence.

**Phase 2, recon.** Stack (write every variant in its styling system and motion library); materials (colors, radii, spacing, fonts, easing and duration tokens, components to reuse); personality (playful consumer app or crisp dashboard bounds the boldest variant); context (background, neighbors, sizes); baseline (an existing piece is variant 1, unchanged). No project at all: go to the standalone branch in Phase 5 with a restrained default (neutral grays, one accent, system font stack).

**Phase 3, loadout.** Load these before writing variant code, by what the brief involves, and apply them to every variant equally:

| Brief involves | Load |
| --- | --- |
| Text as the design (headlines, editorial, docs, data tables, a type scale) | `leo-product-design-typography-rules` |
| Palette, accent, theme, dark mode, contrast | `leo-product-design-color-rules` |
| Cards, modals, dropdowns, elevation, borders, glass, hero, pricing table, landing page, blog | `leo-product-design-visual-foundations-rules` |
| Motion (entrances, exits, gestures, drag, press and hover feedback) | `leo-product-design-ui-motion-rules` |
| Inputs, buttons, validation, signup, checkout, settings, long lists, heavy media | `leo-product-eng-frontend-craft-rules` |
| The API of the component being promoted (Phase 7 only) | `leo-product-eng-react-component-rules` |

Every run: `leo-product-design-visual-foundations-rules` before building (hierarchy, spacing, restraint), and it and `leo-product-eng-frontend-craft-rules` again before the user sees the picker. If a skill is not installed, say so and proceed; do not invent its rules. Done when you can name each loaded skill and the dimension it owns in this run.

**Phase 4, directions.** Default 3 variants, up to 5 when asked or the space is wide. List each with a name that describes the direction ("Quiet", "Editorial", "Playful", "Dense", never "Option A") and its axis. Two directions that differ only in accent color or copy are one direction: replace one.

**Phase 5, harness.** Branches by what exists:
- **Project with a dev server (default):** an isolated route (`/proto/<slug>` or the framework's equivalent), one file per variant plus a small harness file; no types, no tests; nothing in production imports it.
- **No project or static context:** one self-contained HTML file with inline CSS and JS.
- **Context that cannot be faked:** the in-place picker below.

Picker markup, styles, keyboard wiring and placement come verbatim from [variant-picker-harness.md](variant-picker-harness.md). The harness shows one variant at a time, full size, in realistic surroundings (a toast needs a page behind it, a card needs siblings, a button needs a form); never side-by-side thumbnails. Switching is instant.

*In-place branch.* Only when the surrounding state genuinely cannot be reproduced in an isolated route (a step deep in an authenticated flow, a cell in a live data table, layout that depends on real parent or server state). State the reason out loud, then hold all four: (1) variants still live in the throwaway directory and the real component imports none of them; (2) one mount block at the call site, fenced in greppable comments naming the prototype, never props, conditionals or variant branches inside the real component; (3) dev-only and fails closed: gate on the environment, not on a flag someone could ship enabled, and render the real component when the gate is unavailable; (4) real neighbors, still the worst content.

When the brief has numbers (duration, easing, spring, blur, radius, offset), add the control panel from [variant-controls.md](variant-controls.md): an undecided number belongs on a slider.

**Phase 6, verify and hand off.** Flip through every variant yourself: each renders, each interaction responds, the console is clean. Run the `leo-product-design-reviewer-critique-review` flag-on-sight items over each (`transition: all`, unlabeled icon buttons, sub-16px inputs, animated layout properties, missing reduced-motion); screenshot each if browser tooling exists. Present the set and **stop, the choice is the user's**:

| # | Variant | Axis | When it is the right choice | Its cost |
| --- | --- | --- | --- | --- |
| 1 | Quiet | Minimal motion, borders over shadows | A daily-use tool | Least memorable |
| 2 | Editorial | Large type, generous whitespace | The moment deserves weight | Eats vertical space |

Close with where the picker runs (URL or file path) and the keys to flip. Never pre-pick a favorite in the table; if asked, answer from the product's personality and frequency of use.

**Phase 7, promote and write the decision.** First write the decision, the only artifact that survives:

```md
Dropdown entrance — decided from /proto/dropdown
- Direction: scale + fade, not slide
- scale from 0.96, opacity 0 → 1
- 180ms enter, 140ms exit, cubic-bezier(0.32, 0.72, 0, 1)
- Rejected: slide-down felt heavy at 200ms and jittery below it
```

The rejected options are the part that saves the most time. Then integrate the winner following the project's conventions (`leo-product-eng-react-component-rules` if it becomes a shared component) and delete the prototype directory and route, and on the in-place branch the mount block too. Grep for the fence comments and confirm nothing is left.

## Invocation variants

| Invocation | Behavior |
| --- | --- |
| `<description>` | Full workflow: scope, recon, loadout, 3 variants, picker, wait for choice |
| `<description> x5` | Same, with that many variants (capped at 5) |
| `tune <variant>` | Keep one variant, put its numbers on the control panel from [variant-controls.md](variant-controls.md) |
| `riff <variant>` | New round: keep the harness, generate a fresh set diverging around that variant |
| `keep <variant>` | Write the decision, promote that variant, delete the prototype surface |
| `keep <variant>, leave the picker` | Promote, but keep the prototype surface |

If two variants converged while you built them, cut one and say so: two distinct directions beat three padded ones.
