
# Design Foundations

Most details are invisible individually and compound: a half-pixel-snapped icon, a tabular-nums price column, a border that recedes instead of sitting on top. This skill encodes those calls (Emil Kowalski's design engineering practice) as paired right/wrong decisions: apply them when producing UI, cite them when reviewing it.

**Styling systems:** when a task involves writing styles, detect and match the project's existing approach — Tailwind, plain CSS, CSS Modules, CSS-in-JS, vanilla-extract, whatever is already there. Never impose a different styling system. The values below (durations, ratios, alpha borders) translate to any of them.

## Quick Reference

| Topic | File |
| --- | --- |
| Iconography and illustration craft (stroke weights, optical alignment, icon semantics, illustration cohesion) | [icons-and-illustrations.md](icons-and-illustrations.md) |

## Core Principles

1. **One primary action per view.** If three buttons carry equal visual weight, none of them is the next step. Demote: primary, secondary ghost, text link.
2. **Hierarchy is subtraction.** Make the important thing prominent by making everything else recede — don't make everything louder.
3. **Restraint reads as intent.** Fewer colors, fewer font weights, one icon library, three illustration colors instead of six. A limited palette looks decided; a full one looks indecisive.
4. **Specific beats generic.** "Save changes" beats "Submit". "Your email must include an @ symbol" beats "Invalid input". Empty states say why and what to do next.
5. **Borders and shadows should recede, not sit on top.** Alpha-based borders (`rgba(0,0,0,0.08)` in light mode) and layered shadows read as physical; solid hex borders and single big shadows read as pasted on.
6. **Use semantic tokens and perceptual color spaces.** `--color-border-subtle` over raw hex; OKLCH over HSL when comparing or deriving lightness; `color-mix` over hand-picked hover hexes.
7. **Space with system, not eyeballing.** `gap` over per-child margins, paragraph spacing tied to line-height, line length capped at 65ch, inner radius = outer radius − padding.
8. **Every state is designed.** Default, hover, focus, active, disabled, loading, empty, error — each visually distinct. A missing pressed state makes a button feel dead.
9. **Accessibility is a floor.** Focus rings, labels wired to inputs, real `<button>` elements, color-plus-icon-plus-text for errors. Non-negotiable, not a polish pass.
10. **Know when to break the rules.** Several pairs below are trick questions on purpose — tabs, baseline grids, contrast specs. The rule is the default; context decides.

## How to Review UI

When auditing existing UI, present findings as a single markdown table with `| Before | After | Why |` columns — one row per issue, the Why column giving the one-line reason. Don't use stacked "Before:/After:" lists. And review with fresh eyes when possible: flaws invisible at the end of a build session are obvious the next day.

## Typography
Depth in `leo-visual-typography-rules`; the audit calls:
- Large display type: optical kerning. Uppercase labels: loosened tracking.
- Paragraph spacing = 1× line-height; body capped at 65ch.
- Declare a fallback stack matched to the webfont's x-height and weight (no layout shift). Load only the weights you use.
- Light weights fail small (illegible at 11px, fine at 32px). Pair for contrast (sans with serif), not similarity.
- Number columns: `font-variant-numeric: tabular-nums`. Widows: `text-wrap: balance` or `pretty` (a 3-line headline can end up with a short line 1; a manual break may win).
- Hover emphasis without layout shift: a variable-font weight axis. Footnote `<sup>` sized and shifted by hand.
- Italic is for citations and stress, bold for UI emphasis. Never underline non-links. Use `…`, never `...`.

## Color
Depth in `leo-visual-color-rules`; the audit calls:
- Light-mode 1px borders `rgba(0,0,0,0.08)`, not solid `#e0e0e0`; dark-mode borders the opposite (solid `#2a2a2a`-style, not `rgba(255,255,255,0.1)`, which glows).
- Cards: three stacked shadows, not one large drop shadow.
- Hover via `color-mix(in oklch, var(--color) 85%, black)`, not a hand-picked hex. OKLCH when lightness must match (HSL lies: blue and yellow at 50% L are not equal). Light tints by reducing chroma, not opacity.
- Dark mode: desaturate brand colors 20-30%; keep layering (the top surface is the lightest dark grey); never inverted light mode.
- Neutrals take the brand hue's temperature (cool greys with blue); never pure `#808080`.
- A green brand color needs a distinct success color. Disabled uses a muted token, not `opacity: 0.4`.
- Semantic tokens (`--color-border-subtle`) over raw hex. Contrast: WCAG AA and APCA disagree (3:1 fails AA body text but can pass APCA for large text); judge in context.

## Layout and spacing
- Nested radii: inner = outer − padding (`surfaces.md`).
- Space siblings with parent `gap`, not child margins (margin leaves a trailing gap and bleeds past the component).
- Baseline grids suit long-form editorial, rarely dense product UI. A simple marketing page needs 8 columns, not 12.
- Cap content at about 1200px, centered. Set breakpoints where the content breaks, not at 768/1024.
- Sticky headers get `max-height` in `dvh` (an 80px header on a 667px landscape viewport leaves no content room).
- Fixed bottom CTAs on mobile respect `env(safe-area-inset-bottom)`.
- Symmetric two-column layouts feel static: offset a wide column against a narrow one.
- Text over full-bleed images needs a scrim and a contrast check; default to text beside or below the image.

## Information architecture
- Forty flat settings bury everything: group with a sidebar and progressive sections.
- Never put "Delete" beside "Confirm": separate destructive actions with whitespace.
- Name things by the user's mental model ("Send messages in the background", not "Enable async relay mode"); search queries show the mismatches (users search "invoices", nav says "Billing").
- Tabs are for views of the same thing ("This week / month / year").
- Onboarding that creates the first item in one step beats an 8-stop tour.
- Avoid three levels of nested dropdowns; use breadcrumbs where depth is unavoidable.
- Error pages say what went wrong and offer one specific recovery action.
- Anchor the primary action in view; do not bury it at the bottom of a long page.

## Interaction
- Hover confirms affordance (color change plus cursor). Buttons need a pressed state.
- Never a bare `outline: none`: replace the focus ring with `outline` plus `outline-offset: 2px`.
- Long loads get skeletons, not spinners. Prefer optimistic updates that revert on error. Debounce search at about 300ms.
- Touch targets 44×44px minimum. Trigger on `mouseup`, not `mousedown`.
- Auto-advancing code inputs break correction: wait for tab. Copy buttons confirm (a checkmark for about 1.5s). Sliders update live during drag.
- `<label>` toggles its input. Validation errors sit inline next to the field, not stacked above the form.

## Motion timing
Depth in the UI motion rules reached through the `designer` dependency; the audit calls:
- Hover 150ms (400ms feels like thinking). Staggered list entrances at about 40ms. Any wait over 400ms needs a spinner or skeleton.
- Entrances `ease-out`, exits `ease-in`, and asymmetric (an exit is not a reversed entrance).
- Modals and popovers scale from their trigger; a viewport-centered modal with no anchor stays centered.
- Never `transition: all`: list the properties. When three elements would clash, move one at a time.
- Disable transitions during a theme switch (`disableTransitionOnChange` with `next-themes`). Respect `prefers-reduced-motion`.

## Accessibility
- `aria-label` names the action (`"Search"`, never `"icon"`). Real `<button>`, never `<div role="button">`.
- Errors carry three signals: red border, icon, message text.
- Long navs get a visually hidden "Skip to content" link that shows on focus.
- `<label for>` wired to the input `id`. Modals trap focus. DOM order matches visual order (no `order: -1` reshuffling).

## Copywriting
Depth in the `interface-copy` dependency; the audit calls:
- Specific labels ("Save changes", not "Submit"); errors say how to fix ("Your email must include an @ symbol", not "Invalid input").
- Placeholder is never the label. Empty states give context and a next step. Sentence case. Front-load the important word. Drop "please".

## Components
- One primary, one secondary ghost, one text link; equal primaries mean no next action.
- Inputs show distinct default, hover, focus and error states.
- Badge implies a count, tag a category; a "New" marker is neither and needs its own treatment.
- Tooltips hold nothing interactive (use a click popover). Right-aligned tabular numbers do the work zebra striping compensates for.
- Toast duration from word count (about 200-250 wpm), not a flat 2s.
- Do not wrap a whole card in one `<a>` (it kills text selection and announces the card as one link): give it a distinct CTA link.

## Common mistakes checklist
When a UI "looks off", check: more than one primary button; solid hex borders in light mode or glowing alpha borders in dark mode; raw hex instead of tokens; lines wider than 65ch; uppercase labels without tracking; proportional figures in number columns; child margins instead of `gap`; inner radius equal to outer; focus outline removed; placeholder as the only label; generic copy ("Submit", "Invalid input", "Something went wrong"); color-only error signaling; two icon libraries on one surface; `transition: all`; no `prefers-reduced-motion` handling.
