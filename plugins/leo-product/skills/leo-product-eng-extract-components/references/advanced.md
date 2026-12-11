# Component library: extraction scan, composition, audit traps, visual verification

## Extraction scan: reading class clusters

Raw clusters are mostly generic utility stacks (`flex flex-col gap-md`, 80+ uses). Those are idiomatic Tailwind with token values; wrapping them in a `Stack` adds an import for no gain, so they fail the "why is the existing one not enough" gate unless the repo already wants layout primitives. Candidates worth extracting are clusters with a **semantic role**: group by directory to see the intent (page container, form-field group, divided list, overlay body), then check whether a shared component already exists and is merely not used (migrate call-sites, do not create a second one).

## Evaluating composition and existing-component patterns

Run this in every Audit and before step 4 of Extract. Class-string counts alone miss most real candidates.
1. **Prop bundles first (highest yield).** For each library component, count call-sites passing the same prop set or the same value: `LinkComponent={Link}` 167 times means a provider, `variant="darker"` overridden in 44 of 47 uses means the default is wrong, the same Button `variant/size/padding` triple 90 times means a missing variant. Also count handler wiring repeated around a component (`field.onChange` + `field.onBlur`, `error={!!fieldState.error}`).
2. **Nested structure, not flat sequences.** Parse each file's JSX tree and compare nested shapes (4+ tags, 3+ files, props varying by data only). Flat tag-sequence and className-repeat scans were noise. If most hits are the library's own compounds, the markup is already extracted and the gap is in props and wiring. Script it in a scratchpad, never in the repo.
3. **Existing-component reuse.** List the library's components first. Then look for: wrappers that only rename or forward props, local re-implementations (card, stat tile, list row, empty state, tag, tab, filter, drawer, form-field block), raw HTML where a primitive exists. Verdict is "extend or migrate to the existing one", not "create".
4. **Library API quality, as consumers see it.** Count props per component and independent variant axes (a Button with ~20 axes, a Card with four overlapping padding axes, deprecated props still used 32 times). Signals of a weak API: consumers pass the same prop bundle 3+ times (missing preset/variant); the same `className` override 3+ times (missing variant); config objects or many `renderX` props that consumers work around; boolean modes that fork markup; parts always used together in one order (missing compound component).
5. **Repeated assemblies:** modals with one fixed shape (e.g. 16 delete-confirm wrappers), local components doing one job under three names, table column configs, form sections, chart wrappers (recharts breaks on wrapper components, so extract spreadable prop presets), inline SVG shapes (progress ring), duplicated helpers (`rg '^(export )?(const|function) ([a-z]\w+)'`, names in 3+ files; diff bodies by hashing).
6. **Per-candidate verdict:** leave / local helper / app-shared / change an existing library member / new library member (see "Abstraction is not promotion"), with a props/children sketch and the failed membership test if it stays out.

## Abstraction is not promotion

Finding duplication means "abstract it", not "add it to the library". Pick the lowest rung that removes the duplication:
1. **Leave it** (utility strings, look-alikes, one-offs).
2. **Local helper/hook** in the module that uses it.
3. **App-shared module** (domain-named, e.g. `DeleteConfirmModal`, a domain hook, a copy/format preset).
4. **Library default/variant/provider change** to an existing member (fix the wrong default, add the missing variant).
5. **New library member** (last resort).

A new library member must pass all of these: generic name and no domain, API or copy imports; used by 3+ consumers across 2+ modules (or apps) with the same intent; carries behavior or a11y that consumers would otherwise re-implement (focus, keyboard, ARIA, responsive, token mapping), not just a class string; a stable API with no per-caller flags; ownership, a story and tests are affordable. Cost of membership: every library component is public API, needs docs, a11y review and a migration path on change. If it fails any test, it stays at rung 3 or lower, even at 100+ uses.

Report each candidate with its rung and the failed test, and rank by **library value** (consumers x behavior carried x API stability), not by raw count.

## Audit traps (measurement errors that produced wrong conclusions)

| Trap | Fix |
|---|---|
| "Wrong default" read from call-sites that pass the prop (`showSeparator` 24 true / 1 false) | Divide call-sites passing the prop by ALL usages of the tag (24 of ~335 is a correct opt-in). A default is wrong only when most usages override it. |
| Prop-name grep counts local variables and other components (`isCompact` 51, `Callout.showIcon` 32 of 27) | Count only the prop declared on the component's props type and passed on its JSX tag. A numerator above the denominator means a second component matched. |
| Boolean "mode" count from a regex alone (177) | Split state flags (`isLoading`) from presence toggles (`showIcon`, `noBorder`) from real forks. Only a prop that swaps the whole layout is a variant candidate; check the body for the branch. |
| "N components without stories" counted by sibling file | Drop files that export no component, then parts whose parent's stories already render them. Report the rest as "not named in any nearby story", not as a gap. |
| Raw-element or class-cluster counts without a denominator | Report library usages beside raw ones (28 raw `<button>` vs 843 `Button`). |
| A prop bundle found by count (`Button asChild` 121) not traced to its child | Look at what it wraps: 118 of 121 wrap `<Link href>`, so the fix is one link-button preset (rung 4), not 121 overrides. |
| `className` kept on a library component "for layout" | Forbidden. Count overrides first: they split into placement (wrapper div), size/touch (existing props), library-owned looks (variants) and feature skins (named variants). Classes the component already has are redundant: delete, do not port. |
| `Omit<Union, K>` on a props union | Collapses the discriminated branches; omit per member (`T extends unknown ? Omit<T, K> : never`). |
| `as const` config with `compoundVariants` | The readonly array fails cva's mutable type; put `compoundVariants` outside the `as const`. |
| A cva variant sets a property another axis owns (`rounded-full` vs the `rounded` axis) | The later axis wins; make the caller pass the axis prop. |
| BSD `sed` has no `\U`; `cd` drifts between calls | Case-convert in python; use absolute paths and `pnpm -C` or `git -C`. |

## Verifying a migration visually (before/after)

- **One temp composite story, not one load per story.** Add an untracked `zz-tmp-all/all.stories.tsx` to both the base checkout and the branch: `import.meta.glob([...story files of the touched dirs])`, `composeStories(mod)` for each, every story in a `<section data-cell="file::Story">`. Point `STORYBOOK_STORIES_GLOB` at that file, then per width (1440, 390) take one page load per server and one element screenshot per cell, md5 them. Delete the temp file from both trees afterwards.
- **Shard and lazy-load when heavy.** Eagerly importing ~90 story files (~650 stories) crashed the browser at 3.6 GB. Use `import.meta.glob` WITHOUT `{ eager: true }`, read `?shard=i&total=N`, load only `entries.filter((_, i) => i % total === shard)` (N=8 gave ~80 cells per page, under 1 GB), and loop shards x widths x 2 runs keyed by `width|cell-id`. The story id is `all--everything`. Check one shard by hand (cell count above 0) before the full run, and run the loop as a script file under `nohup`, with quoted heredocs.
- **Robust capture.** Wait for `[data-cell]`, poll until the count is stable, collect ids with one `page.evaluate`, screenshot each by `[data-cell="id"]` in its own try/catch (iterating `locator.all()` during render killed the run).
- **Checkpoint.** Write the result JSON after every shard, keep PNGs on disk, skip any `width|shard|run` already recorded, and run base then branch as separate steps with a marker file each. Never auto-continue to the branch if the base side logged `shard fail`.
- **Cap memory (default 8 GB):** one Storybook at a time (base first, kill it by PID, then the branch), one browser, one page.
- **Flake control:** shoot each cell twice per side; a diff counts only when both shots of each side agree and the sides differ. Wait for fonts and images.
- **Look at every real diff.** Two true regressions surfaced only this way: a text-variant back link that turned brand blue, and an icon gap that grew from 2px to 4px.
- Kill servers by PID (`pkill` is forbidden) and check `lsof -iTCP -sTCP:LISTEN` is empty.
