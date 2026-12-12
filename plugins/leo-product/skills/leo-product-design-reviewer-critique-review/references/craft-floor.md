# Craft floor

Distilled from impeccable (pbakaus/impeccable v4.0.3, Apache 2.0, (c) Paul Bakaus); a rewrite of the model-usable knowledge, not a copy.

Operate thresholds for the product review. The visual thresholds (C1 colour, C2 shadow, C3 spacing, C4 typography, C5 motion) are judged by the shared visual base through the `visual-review` dependency and restated here only as IDs so findings can cite them; C6 states, C7 microcopy and C8 completeness are Operate-specific and owned here. The gate (F1-F7 in `scoring.md` §1) stays the only P0 source. A craft-floor miss is **P1** in its category (P2 when isolated to one element) and is cited by ID. Builders read it before editing UI; reviewers check it on the built result in one shared render, never as separate screenshot trips. A pinned brief or the committed world overrides the defaults below, except C-R3.

## Checks (category, ID, threshold)
| ID | Category | Passes when |
|---|---|---|
| C1 | Color & contrast | Body and placeholder text at least 4.5:1, large text 3:1; on colored surfaces secondary text is tinted from that hue, never gray |
| C2 | Visual hierarchy | Shadows have offset and soft blur; a zero-offset colored halo is decoration |
| C3 | Spacing & layout | Tight groups, generous separation, more space above a heading than below (read computed values) |
| C4 | Typography | Body measure 65-75ch, display at most 6rem, tracking not below -0.04em, balanced headings, obvious scale and weight steps; real copy run at every breakpoint |
| C5 | Motion | One authored moment, not scattered effects or one identical entrance per section; exponential ease-out from a visible default; blur, clip-path, mask, shadow allowed when smooth |
| C6 | Interaction states | Hover, disabled, loading, error, empty, plus real content, working controls and keyboard focus |
| C7 | Content & microcopy | Product language; controls name their action; errors name problem and recovery |
| C8 | Completeness | Every brief requirement present and findable within seconds |

## Refuse by default (AI slop category; catalog in `checklist.md` §9)
Same-size icon-heading-text cards as page structure; nested cards (always wrong); the hero-metric template (big number, small label, supporting stats); section numbers unless the sequence carries information; a modal for a task needing neither interruption nor protected focus; gradient text; decorative glass and blur; a colored side border above 1px on cards, list items, callouts and alerts; sparklines, progress rings and soft rounded rectangles standing in for content; monospace as a "technical" costume; light or dark chosen by category instead of the use scene.

- **C-R3:** a kicker or eyebrow above a heading is the base's `kicker-above-heading` Reflex tell: a finding unless a recorded waiver with a reason earns it. One rule, one home — the base owns it.
- The rest are defaults, not bans: a brief's own words can earn them. Reaching for one when the axis is free means no decision was made; the fix is to rewrite the element, not soften it.
- The floor holds mechanics and never picks the direction.
