# Lane C — Mobile

The lane where "works in Chrome" means nothing: every item is real-hardware behavior. This is the ship-check subset; full reasoning and deeper cases (PWAs, sheets, gestures) live in `leo-product-eng-frontend-craft-rules`.

## C1. Never disable zoom — BLOCKER
`user-scalable=no` and `maximum-scale=1` block low-vision users; they exist as a workaround for input zoom (C3), so remove them and fix the input. Viewport meta: `width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content`.
**Hunt for:** `user-scalable`, `maximum-scale`, `maximumScale`, `userScalable` in the viewport meta or the Next.js `viewport` export.

## C2. Hover is gated — SHOULD FIX
Touch has no hover: the first tap applies `:hover` and leaves it (a button that scales on hover stays scaled). Wrap hover styles in `@media (hover: hover) and (pointer: fine)` and give touch press feedback through `:active`. Tailwind v4 `hover:` already compiles to `@media (hover: hover)`; in v3 add `future.hoverOnlyWhenSupported` to the config, the root fix for every instance.
**Hunt for:** `:hover` rules outside `@media (hover: hover)`.

## C3. Inputs are 16px on touch — BLOCKER
iOS Safari zooms the page when focus lands on an input under 16px and doesn't zoom back. Set `input, textarea, select { font-size: 16px; }` (or only under `@media (pointer: coarse)` if desktop needs smaller); Tailwind `text-base md:text-sm` on the shared input. While there: `inputmode="numeric"` for codes, `"decimal"` for amounts, `type="email"` / `"tel"`, `autocapitalize="none"` and `autocorrect="off"` on usernames and codes, `autocomplete="one-time-code"` on verification inputs, `enterkeyhint="search"` / `"send"` / `"done"`.
**Hunt for:** `font-size` under 16px on `input`, `textarea`, `select`; `text-sm` / `text-xs` on them or on a shared `Input`; a small-text contenteditable editor.

## C4. Tap targets are 44px — SHOULD FIX
A 28px icon button mis-taps. The visual can stay small, the hit area can't: `.icon-button { position: relative; } .icon-button::before { content: ""; position: absolute; inset: -10px; }` (Tailwind `relative before:absolute before:-inset-2.5`). Two hit areas must never overlap: shrink an extended area that collides with a neighbor.
**Hunt for:** icon buttons under 44px (`size-6`, `h-8 w-8`) with no padding or pseudo-element extending the hit area; toast dismiss buttons; table row actions; pagination.

## C5. Taps feel instant — SHOULD FIX
`touch-action: manipulation` on `button, a, input, [role="button"]` removes the double-tap-zoom wait so `click` fires immediately; `:active` press feedback (`transform: scale(0.97)` with a 100ms transition) responds when the finger lands.
**Hunt for:** tappable elements with no `touch-action`; buttons with no `:active` rule.

## C6. Tap highlight is off, and press feedback replaces it — SHOULD FIX
The translucent flash on anything clickable is the loudest "this is a website" signal: `html { -webkit-tap-highlight-color: transparent; }`, then ensure every control has its own `:active` state (C5), since you removed the browser's only feedback.

## C7. Viewport height is `dvh` or `svh`, not `vh` — SHOULD FIX
`100vh` is the *largest* viewport (URL bar collapsed), so on load a `100vh` shell overflows and a bottom-pinned button sits under the bar. App shells and drawers: `height: 100dvh` (tracks the visible area); marketing heroes: `min-height: 100svh` (stable, no shift on scroll). Tailwind `h-dvh`, `min-h-svh`. Desktop-only admin tools can keep `vh`; note it.
**Hunt for:** `100vh`, `h-screen`, `min-h-screen`, `max-h-screen`, `calc(100vh - …)`.

## C8. Safe areas are respected — SHOULD FIX
Fixed headers, bottom tab bars, toasts and sheets sit under the notch or home indicator without this. Both halves are required: without `viewport-fit=cover` every `env()` is `0`. Use `padding-top: env(safe-area-inset-top)`, `padding-bottom: env(safe-area-inset-bottom)`, sheets `calc(1rem + env(safe-area-inset-bottom, 0px))`.
**Hunt for:** `position: fixed` / `sticky` elements at `top: 0` or `bottom: 0` with no `env(safe-area-inset-*)`; the toaster's offset; `env()` without the meta tag.

## C9. Scroll doesn't chain or pull-to-refresh in app UI — SHOULD FIX
In an app shell, drawer or chat list, scrolling past the end shouldn't rubber-band the page or trigger Android pull-to-refresh: `html, body { overscroll-behavior: none; }` (skip on a scrolling document where pull-to-refresh is welcome) and `overscroll-behavior: contain` on inner scrollers. Never `touchmove` + `preventDefault()`: it blocks scrolling and makes the listener non-passive.
**Hunt for:** `preventDefault` inside `touchmove`; inner `overflow-y: auto` containers without `overscroll-behavior`; modals whose background scrolls at the end of the modal content.

## C10. Controls aren't selectable; content is — SHOULD FIX
Long-pressing a button selects its label on iOS and long-pressing a link pops the copy callout. Put `user-select: none; -webkit-user-select: none; -webkit-touch-callout: none;` on controls (`button, [role="button"], .tab, .chip, .drag-handle`); content text stays selectable, so never on `body`.
**Hunt for:** `user-select: none` / `select-none` on `body`, `*` or a layout wrapper (a defect); controls without it (polish).

## C11. Gesture surfaces declare their axis — SHOULD FIX
A horizontal carousel without `touch-action: pan-y` jitters the page; a custom drag surface without `touch-action: none` fights the browser for every pointer event; `none` on something the user must scroll past traps them. Prefer `scroll-snap-type: x mandatory` on the track and `scroll-snap-align: start` on slides over a JS gesture for a native-scroll carousel.
**Hunt for:** carousels, sliders, drag-to-dismiss sheets, sortable lists and canvases with no `touch-action`.

## C12. Video autoplays inline — SHOULD FIX
Without `muted` and `playsinline`, iOS refuses to autoplay or goes full screen: `<video autoplay muted playsinline loop>`. Under `prefers-reduced-motion: reduce`, don't autoplay; show controls (A8).
**Hunt for:** `<video` with `autoplay` / `autoPlay` missing either attribute.

## C13. No autofocus on touch — SHOULD FIX
`autoFocus` on touch opens the keyboard unexpectedly and shoves the layout up. Autofocus a modal's first input on desktop only: `autoFocus={!window.matchMedia("(pointer: coarse)").matches}` (guard for SSR).
**Hunt for:** `autoFocus` / `autofocus` / `.focus()` in a mount effect with no pointer gate.

## C14. The keyboard doesn't cover the input — SHOULD FIX
Android Chrome overlays the keyboard on the page, putting a bottom-pinned composer or CTA underneath it. `interactive-widget=resizes-content` in the viewport meta (C1) makes the keyboard shrink the layout viewport so `100dvh` layouts react as on iOS.
**Hunt for:** chat composers, comment boxes and sticky form footers pinned with `position: fixed; bottom: 0`; viewport meta missing `interactive-widget`.

## C15. Fixed bottom CTAs don't cover the last field — SHOULD FIX
A fixed bottom button covers the final field and the home indicator: pad the scroll container by the CTA's height plus the safe area, and the CTA with `env(safe-area-inset-bottom)` (C8). Same for cookie banners and chat widgets: check what they sit on at 375px.

## C16. Sticky headers leave room on a phone — SHOULD FIX
An 80px sticky header on a 667px landscape viewport leaves almost no content. Cap it and give anchored elements `scroll-margin-top` (`[id] { scroll-margin-top: 64px; }`, the header's real height from the code) so in-page links don't land under it.

## C17. Nothing scrolls sideways — SHOULD FIX
One element wider than the viewport makes the page pan sideways: a long URL or email in a card, a `<pre>`, a wide table, a fixed-width element, `100vw` on a page with a vertical scrollbar. Fix the overflowing element (`.card-text { overflow-wrap: break-word; } .table-wrap, pre { overflow-x: auto; }`); `overflow-x: hidden` on `body` hides the symptom and breaks `position: sticky`.
**Hunt for:** `width: 100vw` / `w-screen`; fixed widths over about 340px; `<table>` and `<pre>` with no scrolling wrapper; user-generated strings with no `overflow-wrap`.

## C18. Status bar matches the page — POLISH
One `theme-color` gives a dark bar in light mode or a white one in dark mode. Use one per scheme matching the page's top color (the header background, not the brand color): `<meta name="theme-color" media="(prefers-color-scheme: light)" content="#ffffff" />`, the same for `dark` (`#0a0a0a`), and `<meta name="color-scheme" content="light dark" />`. Next.js: the `viewport` export's `themeColor: [{ media, color }]`; with a class-toggled theme, update the tag from JavaScript. Read the colors from the project's tokens; if unclear, human list (Hard Rule 6).

## C19. Test on hardware — always
Sticky hover, the tap highlight, `vh` and the URL bar, input zoom, the click delay, overscroll, safe areas and the software keyboard don't reproduce in emulation. Run the dev server on `0.0.0.0`, open it by LAN IP on a phone a few years old, inspect with Safari Web Inspector (iOS) or `chrome://inspect` (Android), with the keyboard open and once in landscape. Report as a device check, never as verified.
