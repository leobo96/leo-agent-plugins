# Detection thresholds and confidence tiers

Distilled from gstack (MIT) `review/design-checklist.md`; a rewrite, not a copy. It complements `unslop-design.md` and `craft-floor.md` with grep-able thresholds and a triage split, for reviewing frontend source. Pattern overlap is expected; use whichever already names the pattern.

## Calibrate first
If a DESIGN.md or design-system file exists, read it before judging: anything it blesses is not a finding. No such file: use these defaults. Skip vendor CSS, resets, generated or minified CSS and fixtures.

## Triage
- **Auto-fix (mechanical, high confidence, no design judgment):** `outline: none` with no replacement (use `:focus-visible`); `!important` in new CSS; `transition: all` or transitions on width, height, top, left (animate transform and opacity); justified body text; body text under 16px; uppercase paragraphs.
- **Ask:** every slop finding, typography structure, spacing, missing interaction states, design-system violations.
- **Possible (low confidence, needs a render):** anything that requires visual intent. Never auto-fix; say "verify visually".

## Thresholds
| Signal | Flag when |
|---|---|
| Centered everything | more than 60% of text containers centered |
| Uniform bubbly radius | more than 80% of elements share one radius of 16px or more |
| Display type | h1 above 6rem on a non-poster page; letter-spacing below -0.04em |
| Font families | more than 3 distinct in the diff; a training-data default as the display face |
| Heading hierarchy | a level skipped (h1 then h3) |
| Text measure | no max-width on text containers (lines over ~75 characters) |
| Fixed widths | `width: Npx` on containers with no max-width or breakpoint |
| Spacing | off the stated 4/8px scale, only when DESIGN.md defines a scale |
| Control motion | button, menu, tab or tooltip transition over 300ms (dialogs and drawers may be longer) |
| Frosted glass | `backdrop-filter: blur` on more than one container |
| Touch target | under 44px (low confidence from code alone) |

## Tells worth a line each
- Pulsing dot beside "Live"; image scaling on hover; gradient primary button; "Get Started" and "Learn More" as the only calls to action (name the outcome the click buys); mono type on labels and body; selection color, caret, scrollbar and focus ring left at browser defaults; cookie-cutter section rhythm (hero, 3 features, testimonials, pricing, CTA at equal heights); decorative blobs and wavy dividers where content is thin; icons in colored circles as decoration.
- Hover transforms outside `@media (hover: hover) and (pointer: fine)` stick on touch; keyframes on things users fire twice a second restart from zero (use transitions); an enter or exit animation on a command palette or keyboard-opened menu should be instant.

## Output
`Design review: N issues (X auto-fixable, Y need input, Z possible)`, each as `file:line  [rule]  problem -> fix`. Empty: `No issues found.`
