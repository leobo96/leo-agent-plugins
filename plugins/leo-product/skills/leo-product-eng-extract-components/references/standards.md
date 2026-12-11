# Standards behind the rules (condensed)

The checkable rules from the sources named in `SKILL.md` (Metz/AHA, Atomic Design, DTCG, WAI-ARIA APG, WCAG 2.2, Changesets). Look up the current primary source before quoting a number as normative.

## Extraction and consolidation
- **Rule of three:** extract on the 3rd real use; at 2 uses copy. **AHA:** prefer duplication over the wrong abstraction. If an abstraction needs a new parameter, flag or conditional per caller, re-inline it and re-extract; a candidate with more than 2 boolean props that change one caller's behavior is a wrong abstraction.
- **Checklist before extracting:** 3+ call sites; call sites differ only by data or slots, not branching logic; no domain, API or query imports inside the candidate (presentational only); at most about 8 props and no mode booleans that fork markup; a domain-free name.
- **Interface inventory:** list every UI instance by category (buttons, forms, headings, colors, type), count variants, consolidate; output is distinct variants per category against the target set. **Component audit:** per component record name, variants, props, usages, owner, a11y status, divergence; decide keep, merge, deprecate or build.
- Atomic Design is vocabulary for the level of extraction, not a folder mandate. Graduation: product-local, shared-incubating (marked experimental), core.
- **Strangler migration:** new component beside the old; codemod the call sites; old marked `@deprecated`; delete at usage 0 (verify with knip or react-scanner). One PR per codemod batch, codemod committed apart from manual fixes. Codemod tools: jscodeshift, ast-grep. Dry-run, review the diff, run typecheck and tests, then apply.

## Component API
- Composition (compound components, slots, children) over prop explosion; props that configure content structure (`leftIcon`, `headerRight`, `renderX`) mean a missing sub-component.
- Headless primitives (Radix, React Aria, Base UI, Ark) for behavior and a11y: never hand-roll dialog, popover, menu, select, combobox, tabs, tooltip or accordion focus and keyboard logic; wrap them. shadcn components are owned copies: customize the copy, or wrap it when the repo forbids editing vendored files.
- Variants with cva: semantic names (`intent`, `size`), `defaultVariants`, finite enums, merge the consumer className last with tailwind-merge. `asChild` (Radix Slot) instead of an `as` prop; the child forwards props and ref.
- Controlled and uncontrolled: `value` / `defaultValue` plus `onValueChange`; never switch mode during the component's lifetime.
- React 19: `ref` is a plain prop, no `forwardRef`. Every leaf that renders a DOM element accepts `ref` and spreads `...rest` (`React.ComponentProps<"el">`).
- No `className` or `style` prop (placement belongs to the parent wrapper), no internal data fetching, no hard-coded copy (accept children or labels), expose `data-slot` and `data-state` for styling hooks.

## Tokens
- Tiers: primitive (`color.blue.500`), semantic (`color.text.primary`, `color.surface.raised`), optional component (`button.bg.primary`). Components reference semantic tokens only, never primitives or raw hex or px.
- DTCG format: `$value`, `$type`, `$description`; aliases `{group.token}`; groups can `$extends`; circular references are errors. Style Dictionary v4+ as the transform pipeline. Tailwind v4: `@theme { --color-*: ...; }`, and `@theme inline` when a token references another variable.
- Dark mode swaps semantic variable values under a selector or `prefers-color-scheme`; never duplicate component styles; re-check contrast in both modes.
- Checkable: hex, rgb literals and arbitrary `[...px]` Tailwind values in components are 0 (documented allow list); every semantic token has a light and a dark value.

## Accessibility
- Copy WAI-ARIA APG patterns (dialog, tabs, menu, combobox, listbox, disclosure, tooltip) through primitives. WCAG 2.2 AA for components: text contrast 4.5:1 (3:1 large); non-text contrast 3:1 (borders, focus ring, icons); content on hover or focus dismissible, hoverable, persistent; keyboard operable; focus visible and not obscured.
- Every interactive element has a visible focus ring; icon-only buttons have `aria-label`; Esc closes overlays and focus returns to the trigger; focus is trapped in modals; `prefers-reduced-motion` respected; state never by color alone.
- Run axe (Storybook a11y addon, vitest-axe) on every story in CI: zero violations, exceptions documented. Automated tools catch only part of the issues.

## Documentation and testing
- Storybook CSF3 with `tags: ['autodocs']`; interaction tests in `play` functions; visual regression on every story, light and dark.
- Per-component doc: when to use and not use; anatomy; props table; stories for default, hover, focus, disabled, loading, error, empty; keyboard map; do and don't; related components.
- Unit tests for logic and hooks; stories plus `play` for interaction; one a11y scan per story; one visual snapshot per state; Playwright e2e only for journeys. Test rendered output, not implementation calls.

## Packaging, release, governance
- Library in `packages/<ui>` (pnpm workspaces and Turborepo, `workspace:*`). ESM output, `"sideEffects": false` (list CSS files), an `exports` map with per-component subpaths and `types` first, no barrel that pulls side effects. size-limit per entrypoint in CI; check `publint` and `arethetypeswrong`.
- Changesets on every PR touching the package: removal or rename of a prop or export is major, a new component or prop is minor, a fix is patch.
- Deprecation: `@deprecated` JSDoc with the replacement, kept at least one minor release with a dev-time console warning, codemod shipped with the major, removal at usage 0 or a major bump.
- `react` and `react-dom` as `peerDependencies`, primitives as `dependencies`, no app-specific imports (API clients, routers); knip and sherif for unused exports and dependencies. A named owner per component and an a11y sign-off before stable.

## Metrics
Adoption (share of UI instances using library components, via react-scanner or Omlet); duplicates (jscpd, repeated className clusters, same-name local components); token coverage (hard-coded colors and spacings outside tokens, target 0); bundle size per entrypoint and unused exports (knip); deprecated-usage count; a11y violations (0); story coverage (100%). RSC: components with hooks, events or browser APIs need `"use client"` at the leaf; keep pure presentational components server-compatible; no `"use client"` in barrels.
