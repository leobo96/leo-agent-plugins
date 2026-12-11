# Feeling Native On Mobile

Remove, one by one, the tells that make a web app feel like a website on a phone: viewport, touch, scroll, safe areas, the keyboard, the browser chrome. Motion design is `leo-product-design-ui-motion-rules`; a whole-app pre-launch pass is `leo-product-eng-web-pre-launch-sweep`, which runs a subset of this as its mobile lane. The CSS below is plain CSS; write it in the project's styling system. The values matter, the syntax doesn't.

## Rules

1. **The phone is the source of truth.** Device emulation reproduces none of these bugs. If you cannot run it on hardware, say which fixes you verified from code and which need a device (USB, dev server on the LAN IP, Safari Web Inspector or `chrome://inspect`; an older phone, keyboard open, landscape once, installed PWA if it is a target).
2. **CSS or a meta tag first, JavaScript last.** `(hover: hover)`, `(pointer: fine)`, `env()`, `dvh`, never user-agent or width sniffing, never a `useIsTouchDevice()` hook.
3. **Touch and mouse coexist** (iPad trackpads, touch laptops): gate by capability.
4. **Never disable zoom** (`user-scalable=no`, `maximum-scale=1`): it locks out low-vision users. Fix the input font size (item 4) instead.
5. **Apply each fix where its reason applies**: `user-select: none` on a button is right, on body text a defect.

## Symptom table

| Problem | Solution | Item |
| --- | --- | --- |
| Hover stuck after tap | `@media (hover: hover) and (pointer: fine)` | 1 |
| Gray/blue flash on tap | `-webkit-tap-highlight-color: transparent` | 2 |
| Wrong height | `100dvh` (app) or `100svh` (hero) | 3 |
| Page zooms into input | Input font size 16px minimum | 4 |
| Tap feels laggy | Feedback on press + `touch-action: manipulation` | 5 |
| Taps miss small buttons | 44px hit area through a pseudo-element | 6 |
| Pull-to-refresh hijacks scroll | `overscroll-behavior` | 7 |
| Content stops at the notch | `viewport-fit=cover` + `env(safe-area-inset-*)` | 8 |
| Keyboard covers input or CTA; opens by itself | `interactive-widget=resizes-content` + `dvh`; no `autoFocus` on coarse pointers | 9 |
| Long-press selects button text | `user-select: none` on controls only | 10 |
| Carousel scrolls vertically | `touch-action: pan-y` | 11 |
| Video fullscreen or no autoplay | `muted` + `playsinline` | 12 |
| Status bar color wrong | `theme-color` per scheme | 13 |
| Anchor lands under sticky header | `scroll-margin-top` | 14 |

## Fixes

1. **Sticky hover.** Touch fakes hover on first tap and keeps it. Put every `:hover` rule inside `@media (hover: hover) and (pointer: fine)` (Tailwind v4's `hover:` already does; v3 needs `future.hoverOnlyWhenSupported`). Give touch users `:active` feedback, and never make an action reachable only on hover: render it always at lower emphasis or reveal it on `:focus-within` too.
2. **Tap flash.** Set `-webkit-tap-highlight-color: transparent` once on `html`, then give every tappable its own `:active` state.
3. **Height.** `100vh` is the largest viewport, so it overflows under the URL bar. App shell and drawers: `height: 100dvh` (tracks the chrome). Heroes and first screens: `min-height: 100svh` (never cut off, no shift mid-scroll). `lvh` is the old `vh`. Tailwind: `h-dvh`, `min-h-svh`; `h-screen` carries the bug.
4. **Input zoom.** iOS zooms on focus when the font is under 16px and does not zoom back. `input, textarea, select { font-size: 16px }` (Tailwind `text-base md:text-sm`; `text-sm` alone is the bug). Set the keyboard too: `inputmode="numeric"` or `"decimal"`, `type="email"` or `"tel"`, `autocapitalize="none"` and `autocorrect="off"` on usernames and codes, `autocomplete="one-time-code"` on verification inputs, `enterkeyhint="send|search|done"`.
5. **Lag.** Two causes. (a) The click delay: `touch-action: manipulation` on `button, a, input, [role="button"]`. (b) Feedback on release: style `:active` (`transform: scale(0.97)` plus a background change, 100 to 160 ms ease-out, never below `scale(0.95)`; reuse the project's easing tokens); if JavaScript must draw it, listen to `pointerdown`. The action still fires on `click`, so the user can slide off to cancel.
6. **Small targets.** The visual may stay small, the hit area is 44px: a `::before` with `position: absolute; inset: -10px` on a 24px icon button (Tailwind `relative before:absolute before:-inset-2.5`). Hit areas must never overlap a neighbor: shrink both or add spacing. Checkbox and radio rows are one `<label>` around control and text.
7. **Overscroll.** `html, body { overscroll-behavior: none }`; inner scrollers (sheet content, chat list, sidebar) get `overflow-y: auto; overscroll-behavior: contain`. Never `touchmove` + `preventDefault()` (it blocks scrolling and makes the listener non-passive). Lock page scroll behind a modal with a dialog primitive (Base UI, Radix, vaul), not `overflow: hidden` on `body`, which iOS ignores for touch.
8. **Safe areas.** Add `viewport-fit=cover` to the viewport meta, then pad fixed headers, bottom bars, toasts and sheets with `env(safe-area-inset-top|bottom|left|right)`, for example `padding-bottom: calc(1rem + env(safe-area-inset-bottom, 0px))`. Without the meta tag every `env()` is `0px`. Landscape puts the notch on the side.
9. **Keyboard.** Add `interactive-widget=resizes-content` so Android Chrome shrinks the layout viewport like iOS; a composer at the bottom of a `100dvh` flex column then stays above the keyboard with no JavaScript. Pad a scroll container above a fixed CTA by the CTA height plus the safe area so the last field scrolls clear. Never open the keyboard unasked: `<input autoFocus={!isCoarse} />` with `isCoarse = typeof window !== "undefined" && window.matchMedia("(pointer: coarse)").matches`.
10. **Selection.** On controls only (`button, [role="button"], .tab, .chip, .drag-handle`): `user-select: none; -webkit-user-select: none; -webkit-touch-callout: none`. Never on `body`: users copy addresses, errors and order numbers.
11. **Gestures.** `touch-action` names what the browser may still do: `pan-y` on a horizontal carousel, `pan-x` on a vertical sheet handle, `none` only on a surface that really owns every axis (the user cannot scroll past it otherwise). For a native-scroll carousel prefer `scroll-snap-type: x mandatory` with `scroll-snap-align: start`; hand-rolled drag gestures use springs (`leo-product-design-ui-motion-rules`).
12. **Video.** `<video autoplay muted playsinline loop>`. Under `prefers-reduced-motion: reduce` do not autoplay and show `controls`. Pause when scrolled out of view (IntersectionObserver pattern in this skill).
13. **Status bar.** One `theme-color` meta per scheme (`media="(prefers-color-scheme: light|dark)"`) plus `<meta name="color-scheme" content="light dark">`. Match the color at the very top of the page (the header background), not the brand color. Next.js: the `viewport` export. A class-based theme toggle must update the tag from JavaScript.
14. **Anchors.** `[id] { scroll-margin-top: <sticky header height> }`. Keep the sticky header short: 80px on a 375x667 landscape phone leaves almost no content.

## Baseline

The floor before the first component:

```html
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover, interactive-widget=resizes-content" />
<meta name="theme-color" media="(prefers-color-scheme: light)" content="#ffffff" />
<meta name="theme-color" media="(prefers-color-scheme: dark)" content="#0a0a0a" />
<meta name="color-scheme" content="light dark" />
```

```css
html {
  -webkit-tap-highlight-color: transparent;
  -webkit-text-size-adjust: 100%; /* no font inflation in landscape */
  overscroll-behavior: none;      /* drop on a scrolling document where pull-to-refresh is welcome */
}
input, textarea, select { font-size: 16px; }
button, a, input, [role="button"] { touch-action: manipulation; }
button, [role="button"] { user-select: none; -webkit-user-select: none; }
@media (hover: hover) and (pointer: fine) { /* all :hover rules live here */ }
```

Next.js: the same values as the `viewport` export in the root layout (`width: "device-width"`, `initialScale: 1`, `viewportFit: "cover"`, `interactiveWidget: "resizes-content"`, `themeColor: [{ media, color }, ...]`).

## Never ship

| Never | Instead |
| --- | --- |
| `user-scalable=no` or `maximum-scale=1` | 16px inputs |
| Ungated `:hover`, or an action reachable only on hover | The media query; always render the action or add `:focus-within` |
| `100vh` / `h-screen` for an app shell or bottom-pinned UI; `100dvh` on a hero | `100dvh`; `100svh` |
| Press feedback on `click` only | `:active` / `pointerdown` |
| A 24px hit area on a 24px icon | 44px pseudo-element, non-overlapping |
| `touchmove` + `preventDefault()`; `overflow: hidden` on `body` as scroll lock | `overscroll-behavior`; a dialog primitive |
| `user-select: none` on `body`; `touch-action: none` on something users scroll past | Controls only; `pan-x` / `pan-y` |
| `env(safe-area-inset-*)` without `viewport-fit=cover` | Add the meta tag |
| `autoFocus` with no pointer gate | Desktop only |
| Autoplay video without `muted playsinline` | Both, and none under reduced motion |
| One `theme-color` for both schemes; user-agent sniffing | One per scheme; `(hover)` / `(pointer)` queries |

## Output

Apply the fixes, then in a few lines: **what was wrong** (the symptom and the one-line why), **what changed** (file and declaration), **what needs a phone** (what you verified from code and what to confirm on hardware, for example "open the drawer on an iPhone and confirm the bottom padding clears the home indicator").
