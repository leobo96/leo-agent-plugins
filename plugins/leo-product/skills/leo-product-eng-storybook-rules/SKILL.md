---
name: leo-product-eng-storybook-rules
description: Use when writing or reviewing Storybook stories, i18n glossary implementation, shadcn primitive wrappers, test providers, or test copy assertions. The coder's Storybook and UI-copy mechanics.
---

# Storybook and i18n rules

## i18n implementation
- **No hardcoded user-facing strings.** Every literal that lands in JSX goes through the translation function, fed from the project's message/glossary files.
- **Module copy lives in one typed glossary const per module**, consumed as `t(moduleGlossary.cta.continue)`.
- **Dynamic strings are functions in the glossary** (`inStock(15)`, `minChars(8)`), never string concatenation in JSX.
- **Test copy assertions are taken from the glossary file, never retyped.**

## Glossary scoping
Three tiers. Pick the closest match; never split one domain's copy across tiers.

- **Cross-cutting type-to-label maps go in a shared constants glossary.** Test: where the TYPE lives, not who renders it. A map keyed by a shared-constants union belongs there even with one reader today; the second arrives and duplicates it. Use `satisfies Record<TheType, string>` so a new member fails the build instead of rendering blank.
- **Module-scoped copy** (CTAs, table headers, section and field labels for ONE module, sub-features included) lives in the module-root glossary. **No per-section glossary files**; push entries up under a section key.
- **Static maps reused by 2+ components in a scope** go to a sibling `<scope>.constants.ts`. Don't extract a tiny map that only re-keys something already reachable from a glossary or an `as const` list; inline it.
- **Don't wrap an existing shared key in a new local glossary.** Generic verbs (back, cancel, close, save) already have a shared key; call it directly.

## shadcn primitives
- **Never modify the vendored primitive.** Neutralize conflicting classes in your own wrapper.
- **tw-merge overrides need the same breakpoint** (`leo-product-eng-react-component-rules`).

## Storybook stories
- **Every page/container gets `.stories.tsx`.** No API calls: mock data only, and mock data uses valid enum members.
- **Typesafe `defaultProps` object**; each story spreads it and overrides.
- **Check the Storybook preview config before adding a local Provider wrapper.** The global decorator already supplies the shared providers; don't redeclare.
- **No new component tests over stories** (rules and the one exception: the test strategy). Stories hold args/render only.
- **Test behaviors, not renders** (layer and assertion rules: the test strategy). A routed page's behavior goes in e2e; an existing component test keeps only validation gates and component-only states. A `play` function only drives a story into a UI state (open an overlay, advance a step) and never asserts.
- **No `title:` in story meta.** Let Storybook auto-title from the file path so the sidebar mirrors the folder tree; a story sits next to the component it renders.
- **One story per state, at the highest level that shows it.** When a parent's stories already render a child's states (a share section rendering every slot state), the child gets no story; give a child one only for states its parent cannot reach.

## Review mechanics
- **"Show me" for implemented changes means a running Storybook and the story URL**, not a screenshot. Start the server, confirm it answers, reply with `http://localhost:<port>/?path=/story/<id>`, name sibling stories worth comparing, and stop.
- **Start Storybook from the worktree that holds the change** and verify the server's cwd (`lsof -a -p <pid> -d cwd -Fn`); a server from another checkout silently shows stale code, and each worktree needs its own port.
- **Any turn that touches Storybook ends with the story links**, unprompted, as the last section, grouped by flow. Take ids from the live `/index.json`, not derived from titles (a rename changes the id), and note which stories appeared or disappeared.
- **A screenshot-based visual review means before/after image pairs**, grouped 4-5 groups at a time, even at zero pixel diff. A pixel-diff gate sits beside the pairs as a badge, never in place of them. Crop each pair to the same box; publish images as artifact files, not data URIs. On the review page: red border on changed regions of the "after" image, one tab per group with arrow-key navigation, a per-pair approve control saved in local storage.
- **For bulk before/after shots over hundreds of stories, mount many components in one throwaway (uncommitted) story** and shoot regions per component, instead of navigating story by story. Check that providers/decorators match first; fall back to per-story shots for components that don't compose.

## Storybook workflows
Read the matching reference before the task:
- **Component lookup** (props, usage, reuse before building): `references/component-docs.md`
- **Add Storybook** to a project without it: `references/storybook-init.md`
- **Set up** preview and stories for real components: `references/storybook-setup.md`
- **Upgrade** Storybook: `references/storybook-upgrade.md`
- **Write or update stories** (states, play functions, mocks): `references/write-stories.md`
- **Run story tests** with accessibility checks: `references/test-stories.md`
- **Show components rendered** for review: `references/ui-review.md`
- **Hand UI over for review** (canvas vs Storybook links): `references/review-workflow.md`
- Shared provider wrapper for stories and component tests: `references/test-providers.md`.
- `references/glossary-module.md`: detecting and templating the per-module glossary const and its test.
