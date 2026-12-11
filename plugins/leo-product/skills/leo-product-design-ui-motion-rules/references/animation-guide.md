# Motion rules beyond the SKILL.md decision list

Whether to animate, easing, duration, performance and reduced motion are in `SKILL.md`. These rules are not.

- **Paired elements share timing.** Modal and overlay, drawer and backdrop, tooltip and arrow: identical duration and easing, or it reads as broken.
- **Exits are quieter and faster than enters** (about 20 to 30% faster): a small directional nudge (`translateY(-12px)`, opacity 0, ~150 ms) and no full-height slide.
- **Do not animate the initial page-load state.** Motion is for changes the user causes afterwards. In Motion, `initial={false}` on first render.
- **Disable colour transitions during a theme switch**, so toggling dark mode does not fire every transition on the page.
- **Popover origin** comes from the primitive's CSS variable, for example `transform-origin: var(--radix-popper-transform-origin, var(--transform-origin, top))`.
- **Press feedback** is not for every button: skip it on high-frequency controls.
- **Reduced motion in Motion:** gate `initial` and `animate` with `useReducedMotion()`.

| Smell | Fix |
|---|---|
| `transition: all 400ms ease-in` | Name the properties, 200 ms, `ease-out` |
| Animating `height`, `width` or `margin` | `transform` and `opacity`; grid-rows or clip tricks for expansion |
| Keyframes on an open/close toggle | CSS transition, so it can be interrupted |
| Flicker on hover | Animate a child so the hover area stays still |
| 1px jitter at animation start or end | `will-change: transform` on the animated element |
| New dependency for a simple fade | Use the project's existing stack |

Review checklist, in order: should it animate (frequency)? transform and opacity only? easing matches the enter, move and hover rule? duration under 300 ms with a faster exit? interruptible? reduced-motion path present?
