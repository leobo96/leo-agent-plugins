# Coverage fixes (comment, naming, nullish, heal/Money, Grit, hook)

## Fixed (MISSING/PARTIAL audit rows)
- FE-215 -> rules/core.md (short form), skills/typescript-core "Comments" (five named kinds, delete on sight incl. nearby)
- FE-213 -> typescript-core "Comments" (one-line history exception naming the live constraint)
- FE-214 -> typescript-core "Comments" (delete history comments you meet)
- FE-218 -> typescript-core "Comments" (three justified <=2-line cases)
- FE-219 -> typescript-core "Comments" (comment every non-obvious side effect with the why)
- FE-220 -> typescript-core "Comments" (leo-design rationale states the constraint, never alternatives)
- FE-221 -> typescript-core "Comments" (no reference to the mock/artifact ported from)
- FE-222 -> typescript-core "Comments" (no JSX-anatomy walkthrough)
- FE-231 -> core.md + typescript-core "Comments" (approved cast carries invariant comment)
- FE-255 -> typescript-core "Naming data" (full banned noun list, constants/wire/glossary/locale scope, shipped wire rename = migration)
- FE-245 -> typescript-core "Nullish", react-query-and-forms "Response shape", react-components/references/forms-and-validation.md (hydrate mapper omits absent key)
- FE-247 -> typescript-core "Nullish" (present-and-undefined interface exception)
- FE-257 -> ddd-fcis/SKILL.md (module follows its aggregate, pluralised)
- BE-132 -> ddd-fcis/references/repositories.md, aws-lambda-hono-sst/references/dynamodb.md (heal never REMOVEs an unproven ref)
- BE-114 -> repositories.md, dynamodb.md (canonicalise before zod parse, one public entry, private remaps)
- BE-170 -> ddd-fcis/references/cqrs-and-fcis.md (same-currency calculators stay number; stored *_in_display_currency read returns Money)
- MECH BE-086 -> biome-plugins/no-state-reexposing-getter.grit (`this.#state.<same name>` and `this._x`; plain `this.x` deliberately not flagged: may be a public field)
- MECH BE-051 -> biome-plugins/no-switch-default-without-never.grit (+ fixtures); no-switch-without-default kept
- MECH fg:252 -> check-ts-core.sh useCallback/useMemo in .tsx (not flagged in stories/tests)
- MECH fg:60/62 -> check-ts-core.sh raw <input|<select|<table in .tsx (only those three; label/textarea left out for precision)
- MECH fg:71 -> check-ts-core.sh next/router|next/navigation import under /modules/
- MECH fg:241 -> check-ts-core.sh `  title:` (2-space indent, meta level) in *.stories.tsx
- MECH fg:146 -> check-ts-core.sh .parse( in submit-*/ *command* files under api/ or commands/ (excludes core/, *-services/, functions/, JSON.parse)

## Skipped on purpose
- FE-190, FE-191: source rule text is dangling (cross-referenced but absent), nothing to port.
- FE-002, FE-004: Plannix migration/DESIGN.md process, not portable TS convention.
- FE-010, FE-043, FE-055: UI/i18n/table scope, outside the skills I own for this pass (storybook-and-i18n, react-components SKILL).
- FE-233, FE-253: surgical-change/confirm-first rules belong to engineering-principles / agent-working-style (other agents).
- FE-236: low value carve-out, would bloat typescript-core past budget.
- FE-250, FE-251: composition-root rationale; low frequency, needs ddd-fcis di file budget (di-and-module-interfaces.md already 6.7KB).
- FE-319: plugin-maintenance fact for README/bootstrap, not my files.
- BE-004, 018, 030, 036, 042, 047, 052, 054, 060, 075, 083, 118, 120, 196: low value or source conflict (BE-042/083/196 are open questions in backend.md).
- BE-191..222 (prototype fake-backend cluster), BE-205, BE-207, BE-209, BE-234, BE-236, BE-246, BE-249: not in this pass's job list.
- Other MECHANICAL-NOT-ENFORCED rows not listed in jobs 5/6 (Tailwind spacing, hex colors, setTimeout debounce, queryKey inline, etc.): left for a later pass.
