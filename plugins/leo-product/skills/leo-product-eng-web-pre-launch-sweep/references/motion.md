# Lane F — Motion

The ship-check subset of motion: mistakes that read as *broken* or *slow* to a user, not unrefined to a designer. This lane catches what's objectively wrong and hands taste to `leo-product-design-ui-motion-rules` after launch. To see an animation frame by frame, use `emil-ask-lapse`.

Layout-property animation and `transition: all` are performance checks (B5, B6); reduced motion is A8. Count each once. Apply F1–F8 strictly to product routes; marketing routes get more room on duration and are swept by lane I for scroll theatrics.

## F1. High-frequency and keyboard actions don't animate — BLOCKER when it delays input, SHOULD FIX otherwise
An animation seen a hundred times a day is a tax paid a hundred times a day, and keyboard users move fast (Raycast doesn't animate its menu).
**Hunt for:** enter animations on the command palette; animated highlight on arrow-key navigation; transitions on tab switches in an all-day tool; anything animated by a keyboard shortcut.
Per animation: 100+ per day or from the keyboard, none; occasional (modal, dropdown, drawer), standard under 300ms; rare or once (onboarding, success), may be elaborate. Removing an animation changes something the user may have chosen: ask before deleting one that isn't plainly a mistake. Cutting a command palette's 300ms entrance to 0 is a fix; removing a success celebration is a decision.

## F2. Nothing enters with `ease-in` — SHOULD FIX
`ease-in` starts slow, delaying movement exactly when the user watches for a response.
**Hunt for:** `ease-in` (not `ease-in-out`) in `transition`, `animation` and Motion `ease` props; Tailwind `ease-in`.
Entering or exiting the screen: `ease-out`. Already on screen, moving or resizing: `ease-in-out`. Hover, color, shadow: `ease`, about 150ms. Constant motion (spinner, marquee): `linear`. `ease-in` alone only as the exit half of an enter/exit pair. Use the project's easing tokens (Hard Rule 5); without them, `cubic-bezier(0.32, 0.72, 0, 1)` is a strong entrance default.

## F3. UI animation stays under 300ms — SHOULD FIX
Past 300ms the user waits for the interface to finish performing.
**Hunt for:** durations of 400ms and up (`duration-500`, `duration: 0.5`, `0.6s`) on product UI; `transition` with a long `delay`.

| What | Duration |
| --- | --- |
| Hover, press, color and shadow changes | 100–150ms |
| Tooltips, dropdowns, popovers | 150–250ms |
| Modals, drawers, toasts | 200–300ms |
| Page-level transitions | 300–400ms |

Exits run 20–30% faster than their entrance. A full-screen sheet or a very steep curve can justify more; a 500ms fade on a dropdown can't.

## F4. Nothing enters from `scale(0)` or from off the planet — SHOULD FIX
Scaling up from nothing reads as a glitch; so does a toast crossing the full viewport. Start from `scale(0.95)` plus `opacity: 0` (panels; `0.97` for small elements), with travel of 8–16px unless the element really comes from off-screen, like a drawer.
**Hunt for:** `scale(0)`, `scale: 0`, `initial={{ scale: 0 }}`; `translateY(100vh)` / `translateY(100%)` on small elements.

## F5. Popovers scale from their trigger — SHOULD FIX
A dropdown growing from its own center looks detached from its button. Anchored surfaces scale from the trigger side: `transform-origin: var(--radix-popper-transform-origin, var(--transform-origin, top))` (Radix and Base UI expose it). Viewport-centered modals with no trigger stay centered.
**Hunt for:** popovers, dropdowns, tooltips and context menus with a scale animation and no `transform-origin`.

## F6. Toggled UI is interruptible — SHOULD FIX
`@keyframes` restart from zero when retriggered (a drawer closed mid-open jumps fully open, then closes; a toast stack flickers when a sibling is added). Transitions and springs retarget from the current position: `.drawer { transform: translateX(-100%); transition: transform 250ms cubic-bezier(0.32, 0.72, 0, 1); } .drawer[data-open] { transform: translateX(0); }`. Reserve keyframes for one-shots that always complete (loaders, a first-run entrance).
**Hunt for:** `@keyframes` / `animation:` on anything with an open/closed toggle (drawers, accordions, toggles, tabs, toasts); gesture-driven motion (drag-to-dismiss, sheets) using a fixed tween instead of a spring.
Device list: "open and close each drawer, menu and accordion as fast as you can and watch for jumps".

## F7. Paired elements share timing — SHOULD FIX
Modal and overlay, drawer and backdrop, tooltip and arrow take identical duration and easing; a 300ms modal over a 150ms backdrop reads as two unrelated events.
**Hunt for:** overlay and content with different `duration` / `transition` values in one dialog or drawer.

## F8. Exits exist — SHOULD FIX
An element that animates in and vanishes instantly severs the spatial context. In React the cause is conditional rendering with no presence wrapper. Exits are quieter than entrances: opacity to 0 with a small nudge, about 150ms.
**Hunt for:** `{open && <motion.div initial animate>}` with an `exit` prop but no `AnimatePresence` ancestor (the `exit` is silently dead); CSS enter keyframes with `display: none` on close.

## F9. Resting elements don't animate on page load — SHOULD FIX
Nothing the user didn't cause should move when the page appears (a tab indicator sliding into place, an icon playing its swap on mount, a sidebar animating open on every navigation). Use `<AnimatePresence initial={false}>`, except on a real first-run entrance such as a staggered hero.
**Hunt for:** `AnimatePresence` around toggles, tabs and icon swaps without `initial={false}`; `layoutId` indicators animating from `0,0` on mount; enter animations on elements present at first paint.

## F10. Hover motion doesn't make the target run away — SHOULD FIX
An element that translates or scales on hover moves its own hit area: at the edge the cursor falls off, hover ends, the element returns, and it flickers. Keep the hovered element still and animate a child. Gate hover motion behind `(hover: hover)` (C2); a hover scale on something not clickable is a false affordance, so remove it.
**Hunt for:** `:hover { transform: translateY(…) }` or a hover `scale` above about 1.02 on the hovered element itself.

## F11. Sequential tooltips don't each wait — POLISH
A tooltip delay (about 200ms) stops firing on incidental travel, but once one is open the next in a toolbar opens instantly with no entrance animation. Most primitives do this (Radix `Tooltip.Provider` with `skipDelayDuration`, Base UI's provider); the finding is a provider that is missing or mounted per tooltip instead of once.

## F12. Staggers are short — POLISH
Eight items at once read as a flash; 30–50ms stagger reads as arrival. Cap the total: stagger × count under about 400ms (150ms across twelve items is a two-second wait).

## F13. Watch it on a slow device, slowed down — always
Code can't prove motion correctness. Device list: "open each animated surface on a mid-range phone and watch the first frame"; "in DevTools Animations, slow playback to 10% and watch each enter and exit for a jump"; "with Lapse, record the drawer opening and check for dropped frames". Report these as checks to run, never as verified.
