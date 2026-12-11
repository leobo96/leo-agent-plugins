# Lane G — Theming

A defect sweep of the other theme, not a redesign of it. Owning skills: `leo-product-design-visual-foundations-rules` (shadows, borders, dark surfaces) and `leo-product-design-color-rules` (values, contrast).

From recon, establish the case. No theme toggle, no `dark:` variant in use and no `prefers-color-scheme` rule: single-theme app, run G1 and G8 only. Otherwise, if the second theme is reachable by users (a toggle, or an honored OS setting): run the whole lane; if not (dead `dark:` classes, no way to activate): G2, then G8.

## G1. A single-theme app says so — SHOULD FIX
A dark-only app that never declares it gets white native scrollbars, light form controls and a white flash before CSS loads; a light-only app declaring `light dark` (usually from a boilerplate `<head>`) gets dark native controls and canvas on any phone set to dark, under a UI designed only light. Declare exactly the schemes designed: `:root { color-scheme: light; }` or `dark`.
**Hunt for:** `<meta name="color-scheme">` and the CSS `color-scheme` property; a dark-only app with neither; a light-only app declaring `light dark`.

## G2. Half a dark mode is worse than none — BLOCKER when reachable
Some components have `dark:` classes and some don't, and the OS setting or a leftover toggle activates it: dark cards on a white page, black text on dark cards. This is a decision, not a diff: finish the theme or make it unreachable (remove the toggle, set `color-scheme: light`, stop the `dark:` variant firing). Put both options and their costs on the human list; turning off a broken dark mode before launch is legitimate.
**Hunt for:** `dark:` utilities or `[data-theme="dark"]` rules in some components and absent in the layout, inputs or text tokens; Tailwind `darkMode` set to `media` when the app was designed only in light.

## G3. Text is readable in both themes — BLOCKER for body text
Contrast was checked in the design theme: the muted grey that passes on white fails on near-black, and a brand color that works as a button fill fails as link text on dark. Measurement and repair are A9; here check every pair *twice*. Fast triage on a dark surface (L ≤ 0.25): foregrounds want L at or over 0.75.
**Hunt for:** hardcoded colors in components (`#6b7280`, `text-gray-500`, `text-black`, `bg-white`) that don't flip; muted, secondary, placeholder and disabled tokens in dark; colored badges and alerts (tinted background plus same-hue text); text over images.

## G4. Hardcoded colors don't flip — SHOULD FIX
One `bg-white` dropdown, one `#fff` in an SVG, one `border-gray-200` card is a bright rectangle in dark: the most common and most mechanical dark-mode defect. Point each at the project's existing token; icons use `currentColor` (`<svg fill="none" stroke="currentColor">`). Never scatter new per-component `dark:` overrides: if the project flips a numbered variable scale at the theme root, use the variable (Hard Rule 5). A raster logo with dark text needs a second asset or an SVG: human list.
**Hunt for:** raw hex / `rgb()` / `white` / `black` in component styles; Tailwind palette classes (`bg-white`, `text-gray-900`, `border-gray-200`) in a project with semantic tokens; inline `fill="#000"` / `stroke="#111"` in SVG icons; `<img>` logos with baked-in dark text.

## G5. Elevation survives the dark theme — SHOULD FIX
Stacked translucent black shadows vanish on dark surfaces, dissolving cards, menus and popovers into the page. In dark, collapse each shadow token to one low-opacity white ring (`--elevation-raised: 0 0 0 1px rgb(0 0 0 / 0.07), 0 2px 4px rgb(0 0 0 / 0.06)` in `:root`, `0 0 0 1px rgb(255 255 255 / 0.08)` under `[data-theme="dark"]`). If the project has shadow tokens, add the dark value at the token; if every component hand-writes its shadow, list the surfaces that disappear and name `leo-product-design-visual-foundations-rules`. Image outlines flip too: black at 10% in light, white at 10% in dark, never tinted.
**Hunt for:** `box-shadow` tokens with no dark value; cards and popovers with shadow-only edges; `shadow-*` utilities with no dark counterpart.

## G6. Images and media work on both backgrounds — SHOULD FIX
A transparent PNG with dark text, a diagram drawn for white, a product shot with a white matte: each is wrong on the other background. With an OS-following theme use `<picture><source srcset="/diagram-dark.svg" media="(prefers-color-scheme: dark)" /><img src="/diagram-light.svg" …></picture>`; with a class toggle, render both and hide one by theme class. A missing second asset can't be invented (Hard Rule 6): flag it.
**Hunt for:** transparent PNG / SVG assets with text or dark linework; screenshots of the app's light UI on a dark marketing page; embedded charts with hardcoded axis colors; favicons that vanish on a dark tab bar.

## G7. Third-party surfaces follow the theme — SHOULD FIX
The app goes dark and embedded pieces don't: a white code block, Stripe element, chat widget, map or CAPTCHA. Shiki takes a theme per scheme (`themes: { light, dark }`); Stripe Elements, Clerk and most widgets take an appearance option: pass the app's resolved theme through.
**Hunt for:** syntax highlighter themes (Shiki / Prism) set to one theme; payment, auth and support widgets with `appearance` / `theme` left at default; iframes.

## G8. Browser chrome follows the theme — POLISH
`theme-color` per scheme (C18), `color-scheme` on the root so native scrollbars, controls and autofill match (G1), a `::selection` legible in both, and a favicon that survives a dark tab bar. Autofill paints a pale yellow or blue regardless of theme; if that breaks a dark form: `input:-webkit-autofill { -webkit-text-fill-color: var(--gray-12); box-shadow: 0 0 0 100px var(--gray-2) inset; }`.

## G9. The theme is right on first paint and switches cleanly — see E5, B14
A flash of the wrong theme on refresh is E5; every color tweening at a different speed on toggle is B14. Check both here, count them there.

## G10. Open every route in the other theme — always
Code review finds hardcoded colors, not the screen that simply looks wrong. Device list: "switch to the other theme and visit every route, including auth, settings, empty states, error pages, modals, toasts and themed emails"; "open each dropdown, popover and tooltip in dark and confirm you can see its edge"; "toggle the theme with a modal open". Report as checks to run, never as verified.
