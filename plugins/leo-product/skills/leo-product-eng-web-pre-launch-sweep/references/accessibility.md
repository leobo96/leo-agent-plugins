# Lane A — Accessibility

The lane that excludes people when it's wrong: fix these first. Deeper fixes belong to `leo-product-eng-frontend-craft-rules` (interaction) and `leo-product-design-color-rules` (contrast). Each check has a **Hunt for** line (what to grep or read) and a fix; severity is the default and Phase 3 may adjust it.

## A1. Icon buttons have a name — BLOCKER
A `<button>` whose only child is an SVG is announced as "button". The label names the **action**, never the element or the icon: `<button aria-label="Close dialog"><CloseIcon /></button>`. Decorative icons next to visible text get `aria-hidden="true"`.
**Hunt for:** `<button>` / `<a>` with an icon and no text; `aria-label="icon"`, `"button"`, `"close icon"`.

## A2. Buttons are buttons — BLOCKER
A `<div onClick>` isn't focusable, doesn't fire on Enter or Space and isn't announced as interactive. Use `<button type="button">` (a bare button in a form submits it); navigation is `<a href>`. A card that is one big `<a>` reads as a single link and blocks text selection: give it a distinct CTA link.
**Hunt for:** `onClick` on `div`, `span`, `li`, `svg`, `img`; `role="button"`.

## A3. Focus is visible — BLOCKER
`outline: none` with no replacement blinds keyboard users. Replace it, with `:focus-visible` (no ring on mouse clicks) in grey, black or white, not a brand color: `:focus-visible { outline: 2px solid var(--gray-12); outline-offset: 2px; }`. A ring clipped by a parent's `overflow: hidden` is the same failure: use a negative `outline-offset` or lift the clip.
**Hunt for:** `outline: none`, `outline: 0`, `outline-none` without a sibling `focus-visible` rule (a global reset is the usual culprit).

## A4. Labels are associated — BLOCKER
Clicking a label must focus its input; otherwise screen readers announce the input as unlabeled. A placeholder is not a label. Use `<label for="email">` with `<input id="email">` (or wrap the input); a search field with no room for a visible label gets `aria-label="Search projects"`.
**Hunt for:** `<label>` without `htmlFor`/`for`; inputs with only a `placeholder`, or neither.

## A5. Modals manage focus — BLOCKER
On open, focus moves in; Tab cannot escape; Escape closes; on close, focus returns to the trigger; content behind is `inert`.
**Hunt for:** hand-rolled modals (`position: fixed` overlays toggled by `useState`); overlays with no Escape `keydown` handler.
Use a primitive that does this (Base UI, Radix, native `<dialog>` with `showModal()`). A hand-rolled modal is the finding; swapping in the project's primitive is the fix; a from-scratch focus trap is bigger than a ship check, so it goes on the human list naming `leo-product-eng-frontend-craft-rules`.

## A6. Hidden things are out of the tab order — BLOCKER
A drawer or collapsed panel that is only `opacity: 0` or `translateX(-100%)` is still tabbable and read aloud. Use `visibility: hidden` (add `transition: visibility 0s 200ms` on close to keep an exit animation), `inert={!isOpen}`, or `display: none` when it doesn't animate.
**Hunt for:** `opacity: 0` or off-screen `translate` on panels with links or buttons; mobile nav drawers; accordions collapsing with `height: 0`.

## A7. Errors aren't color-only — BLOCKER
A red border is invisible to colorblind users and silent to screen readers. Use three signals: color, an icon and a message colocated with the field, wired with `aria-invalid={!!error}` and `aria-describedby="email-error"`. The message names the fix ("Your email must include an @"), not the category ("Invalid input").
**Hunt for:** `border-color: red` / `border-red-500` toggles with no adjacent message; an error summary at the top of the form only; success and warning told apart by hue alone.

## A8. Reduced motion is honored — BLOCKER for large movement, SHOULD FIX otherwise
Under `prefers-reduced-motion: reduce`, remove the movement and keep the meaning: a scale-in modal fades, a sliding sidebar fades, a sliding multi-step form crossfades. Never zero out feedback entirely.
**Hunt for:** `transform`/`translate`/`scale` animations and `animate={{ x, y }}` with no `prefers-reduced-motion` or `useReducedMotion` in the file or tokens; autoplaying video and GIFs; `scroll-behavior: smooth`; infinite loops; parallax.
- Wire it with `@media (prefers-reduced-motion: reduce) { .modal { animation: fade-in 200ms var(--ease-out); } }`, Tailwind `motion-safe:` / `motion-reduce:`, or `<MotionConfig reducedMotion="user">` (the default is "never").
- Smooth scrolling is opt-in under `no-preference`. Don't autoplay video under `reduce` (`autoPlay={!prefersReducedMotion} controls={prefersReducedMotion}`). Animated GIF/AVIF: a `<picture>` source with `media="(prefers-reduced-motion: no-preference)"` and a static `<img>` fallback. Pause a loop on a representative frame (`animation-play-state: paused; animation-delay: -0.4s`).
- The blanket `* { animation: none !important; transition: none !important; }` is a finding, not a fix (Hard Rule 4): it removes the fades that say something happened.
- Verify with DevTools Rendering, emulate `prefers-reduced-motion`. The common failure is a "reduced" variant that still moves because one transform lives in a shared class.

## A9. Contrast passes in both themes — BLOCKER for body text, SHOULD FIX otherwise
Measure the real pair: text against the nearest opaque ancestor background. Body text needs 4.5:1 (WCAG AA); text of about 24px and up, and UI components, need 3:1. Cross-check with APCA where the specs disagree: |Lc| ≥ 60 body, ≥ 45 large text, ≥ 30 borders, icons and focus rings.
**Hunt for:** the lightest grey tokens used for text (`--gray-6`…`--gray-9`, `text-gray-400`); placeholder text; text on tinted cards and brand buttons; each again in dark mode; `opacity` on `:disabled` (use a muted token).
Repair in one dimension: move the foreground's OKLCH lightness away from the background's and leave hue and chroma alone (`oklch(0.72 0.14 300)` to `oklch(0.42 0.14 300)`). Raising chroma doesn't help contrast. A placeholder that carries information needs 4.5:1 too.

## A10. Illustrations and decoration are labeled or hidden — SHOULD FIX
Code-built illustrations announce as a pile of divs and decorative images by filename: `<div role="img" aria-label="Diagram of the request flow">`, `<img alt="">` and `<svg aria-hidden="true">` for decoration. An informative image's `alt` says what it shows; a missing `alt` on the only product shot is a blocker.
**Hunt for:** `<img>` without `alt`; decorative `<svg>` without `aria-hidden`; illustration containers with no role.

## A11. DOM order matches visual order — SHOULD FIX
Reorder the markup, not the CSS: `order: -1`, `row-reverse` or absolute positioning makes Tab jump around the screen.
**Hunt for:** `order:`, `row-reverse`, `column-reverse`, Tailwind `order-*` on containers with interactive children; positive `tabindex` (always wrong).

## A12. Page structure is real — SHOULD FIX
Screen reader users navigate by landmarks and headings, and tell tabs apart by title.
**Hunt for:** routes with no `<main>`; more than one `<h1>`; skipped heading levels (`h1` to `h4`); `<html>` with no `lang`; client-side route changes that never update `document.title`.
Pick the heading level from the outline and the size from the type scale: separate decisions.

## A13. Skip link on pages with long navigation — SHOULD FIX
`<a href="#main" class="skip-link">Skip to content</a>` before `<main id="main">`, positioned off-screen (`left: -9999px`) and moved in on `:focus-visible` (`left: 16px; top: 16px`).

## A14. Tooltips hold no interactive content — SHOULD FIX
A tooltip can't be focused, so a link inside is unreachable: interactive content goes in a click-triggered popover.
**Hunt for:** `<a>` or `<button>` inside a tooltip; tooltips as the only place an error or limit is explained.

## A15. Hover enhances, never enables — SHOULD FIX
A control that only appears on hover is unreachable on touch and by keyboard; feedback is visible without hover. Always render the control (lower emphasis is fine) or reveal it on `:focus-within` too.
**Hunt for:** `opacity: 0` then `:hover { opacity: 1 }` and `group-hover:opacity-100` on containers holding buttons; feedback shown only in a hover tooltip.

## A16. Async changes are announced — SHOULD FIX
A toast, form result or "3 results" count that appears silently doesn't exist for a screen reader user. Use `<div role="status" aria-live="polite">` for confirmations and counts and `<div role="alert">` for errors needing attention now. The live region must exist in the DOM *before* the message goes in. Sonner and common toast primitives do this; the finding is the hand-rolled one.
**Hunt for:** hand-rolled toasts and notifications; inline "Saved" confirmations; result counts; form-level errors rendered after submit.

## A17. Time-limited actions pause when the tab is hidden — SHOULD FIX
A toast countdown, undo window or session timer that keeps running on another tab expires behind the user's back: pause on `visibilitychange` (`document.hidden`), and on hover and focus. Toast duration scales with content (about 200-250 wpm), not a flat 2s.
**Hunt for:** `setTimeout` driving visible countdowns with no `visibilitychange` listener.

## A18. Keyboard focus is never lost or off-screen — SHOULD FIX
Deleting the focused row or closing a popover drops focus to `<body>`. After a removal move focus to the next row, the previous one or the list heading; focused elements in scrollers need `e.target.scrollIntoView({ block: "nearest" })`.
**Hunt for:** delete handlers on list rows; conditional rendering that unmounts the just-activated element; focusables inside horizontally scrolled or clipped containers.

## A19. Shortcuts show the right modifier — POLISH
"⌘K" on Windows is a lie: detect the platform, show `Ctrl` elsewhere, bind `e.metaKey || e.ctrlKey`.

## A20. Menus keep their content in the DOM — POLISH
Marketing-page header submenus render server-side and are hidden, not mounted on hover, so screen readers and crawlers see the structure. See lane I.

## A21. Test with a keyboard and a screen reader — always
Code proves attributes exist, not that the reading order or focus path is sane. Put both on the device list, concretely: "unplug the mouse and complete signup, create project, invite using only Tab, Enter, Escape and arrows"; "turn on VoiceOver (Cmd+F5) and listen to the dashboard top to bottom". Report them as device checks, never as verified.

## A22. Automated pass first, then tag what it cannot prove — always
Run an automated scan on the rendered page before the manual items (`@axe-core/playwright` in a spec, or the axe CLI) and keep its findings separate from the hunt lists, each naming the WCAG success criterion. A scan finds roughly a third of issues. What is proven only by reading code or by the scan is `static`; what needs a person (reading order, screen-reader output, zoom to 200%) is `manual, not verified`. Never report a clean scan as "accessible".
