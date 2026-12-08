# MECHANICAL: disposition of every MECHANICAL-NOT-ENFORCED candidate

Source: section 3 tables of `docs/coverage/backend.md` and `docs/coverage/frontend-and-shared.md`.
IMPLEMENTED = Grit rule in `biome-plugins/` (bad + good fixtures, run by `biome-plugins/test.sh`). HOOK-ONLY = needs path or content scoping (or a comment/filesystem view), a fit for `scripts/check-ts-core.sh`. NOT-EXPRESSIBLE = Grit cannot do it reliably. EXISTS-AS-PREREQ = already a prerequisite template.

Rules marked "exempt via overrides" match syntax exactly; scope them (or carve out the primitive/token/adapter files) with `overrides` in biome.json, as for `no-console-log-warn`.

## Backend

- BE-080 serializer pass-through: HOOK-ONLY (`toSnapshot()`/`...state` is only wrong inside `*.serializer.ts`; the call is generic elsewhere)
- BE-086 getter re-exposing nested state: IMPLEMENTED(biome-plugins/no-state-reexposing-getter.grit (already covers `this.#state.<same name>`))
- BE-051 exhaustive switch really exhaustive: IMPLEMENTED(biome-plugins/no-switch-default-without-never.grit (already present))
- BE-172 `.display` without call: NOT-EXPRESSIBLE (needs types: `.display` is also a legit CSS/DOM property; a non-call member access cannot be told apart)
- BE-167 currency in method name: HOOK-ONLY (only banned in `*.engine.ts`; the name pattern is meaningless without the file kind)
- BE-166 display scaling in engines: HOOK-ONLY (`Math.round`/`.toFixed`/`* 100` are legit outside `*.engine.ts`)
- BE-168 `.add` across Money rows: NOT-EXPRESSIBLE (needs types: `acc.add(row.x)` also matches Set/BigNumber accumulators)
- BE-044 engine called in repo: HOOK-ONLY (`XEngine.` is only a violation inside `*.repo.ts`/`*.dynamoRepo.ts`/`*.inMemoryRepo.ts`)
- BE-079 core imports implementations/serializer: HOOK-ONLY (import source is only banned under `**/core/**`)
- BE-101 hydration statics on domain objects: HOOK-ONLY (`static fromRow` is required on serializers, banned on entities/aggregates/repos)
- BE-078 serializer extra statics: HOOK-ONLY (scoped to `*.serializer.ts`)
- BE-078 Row types exported from serializer: HOOK-ONLY (scoped to `*.serializer.ts`)
- BE-104 Row derived from record: HOOK-ONLY (scoped to `*.table.ts` and needs the entity-file import)
- BE-117 legacy types outside sanitizer: HOOK-ONLY (identifier names are legit inside the sanitizer file)
- BE-127 private normalize/heal on repo: IMPLEMENTED(biome-plugins/no-repo-private-normalize.grit (class named `*Repo`/`*Repository`))
- BE-125 sanitizer called from write path: HOOK-ONLY (scoped to `*.ch.ts`)
- BE-109 repo inheriting persistence: IMPLEMENTED(biome-plugins/no-repo-extends-persistence.grit (class named `*Repo`/`*Repository` extending `*Repo|Repository|Base*`))
- BE-106 list_by_x methods: IMPLEMENTED(biome-plugins/no-list-by-method.grit (class methods, interface method signatures, functions))
- BE-111 select without explicit ascending: NOT-EXPRESSIBLE (absence of a later chained call across a query-builder chain; not a node pattern)
- BE-136 handler as free function with deps: IMPLEMENTED(biome-plugins/no-handler-free-function-with-deps.grit (function `run<X>(deps, ...)`; arrow-const form not covered))
- BE-140 declare-then-assign constructor: IMPLEMENTED(biome-plugins/no-declare-then-assign-constructor.grit (approximation: `this.x = x` same-name assignment in a constructor; warn))
- BE-139 handler depends on handler: IMPLEMENTED(biome-plugins/no-handler-deps-on-handler.grit (`*Deps` type/interface member typed `*Command|*QueryHandler`))
- BE-067 execute typed with envelope: IMPLEMENTED(biome-plugins/no-envelope-typed-execute.grit)
- BE-099 `<X>Factory` class: HOOK-ONLY (only banned in `core/domain`; Factory classes are legit in infrastructure)
- BE-098 static async validators: HOOK-ONLY (scoped to `*.validators.ts`; generic static async is already a candidate warning in no-static-async-method.grit)
- BE-087 bare uuid entity id: IMPLEMENTED(biome-plugins/no-bare-uuid-entity-id.grit (object property `id: randomUUID()` only; other shapes not seen))
- BE-023 `_public/` dir or `*.dto.ts`: HOOK-ONLY (filesystem names, no AST)
- BE-019 re-export of imported symbol: HOOK-ONLY (legal in `index.ts`, banned in other files)
- BE-046/047 PascalCase / hyphenated-kind file: HOOK-ONLY (filesystem names, no AST)
- BE-045 test mirror naming: HOOK-ONLY (filesystem names, no AST)
- BE-027 route builds a handler inline: HOOK-ONLY (`new XCommand(...)` is legit in DI wiring and tests; only banned under routes)
- BE-055 route imports domain constants / ch classes: HOOK-ONLY (import source banned only under `**/routes/**`)
- BE-178 bare `.use(requirePermission(...))`: IMPLEMENTED(biome-plugins/no-bare-use-require-permission.grit (one-argument `.use(requirePermission(...))`))
- BE-181 route factory with test-only deps seam: IMPLEMENTED(biome-plugins/no-route-factory-test-deps-seam.grit (`makeXRoutes(deps?)` function or arrow const))
- BE-198 `z.infer` outside edge files: HOOK-ONLY (`z.infer` is legit in `.ch`/`.qh`; banned in repo/serializer/entity/engine/mock files)
- BE-134 enum type via z.infer: IMPLEMENTED(biome-plugins/no-enum-type-from-z-infer.grit (name heuristic `*Type|*KindSchema`; warn))
- BE-254 `.partial()` on a Nullable half: IMPLEMENTED(biome-plugins/no-partial-on-nullable-schema.grit (receiver named `*NullableSchema`))
- BE-257 read schema `.optional()`: HOOK-ONLY (`.optional()` is legit in command schemas; banned only in read schemas (`*.qh.ts`/response schemas))
- BE-088 constants file exporting query functions: HOOK-ONLY (scoped to `core/constants/*.ts`)
- BE-090 `<Entity>Config` record type: HOOK-ONLY (scoped to `core/constants`)
- BE-188 stage ternary / `.tableName` in stack: HOOK-ONLY (scoped to `infra/**/*Stack*.ts`)
- BE-234 `ReturnType<typeof createXModule>`: IMPLEMENTED(biome-plugins/no-returntype-of-module-factory.grit)
- BE-145 static config in factory args: HOOK-ONLY (scoped to `*.module.impl.ts`; tests legitimately pass `tableName`)
- BE-207 mock rows reassign with `Promise.all` callers: NOT-EXPRESSIBLE (needs cross-file caller analysis)
- BE-222 per-feature `*.fixtures.ts` aggregator: HOOK-ONLY (filesystem names, no AST)
- BE-217 spread of stored shape in projection: HOOK-ONLY (`{ ...row }` is legit outside `*.qh.ts`)
- BE-180 new endpoint without `.bru`: HOOK-ONLY (needs the git diff and the filesystem; shell script, not an AST rule)
- BE-004 emoji log prefix absent: NOT-EXPRESSIBLE (rule is not ported; first-character check inside a template/string argument is not reliable in Grit)

## Frontend and shared

- fg:252 no useCallback/useMemo without justification: HOOK-ONLY (already warned by scripts/check-ts-core.sh; the 'previous-line comment' exemption needs comment trivia, invisible to Grit)
- fg:60 no raw input/select/textarea/label: IMPLEMENTED(biome-plugins/no-raw-form-elements.grit (hook only covers input/select; exempt the primitive package via biome overrides))
- fg:62 no raw table markup: IMPLEMENTED(biome-plugins/no-raw-table-elements.grit (table/thead/tbody/tfoot/tr/td/th; exempt the Table primitive via overrides))
- fg:63 no setTimeout+useRef debounce: NOT-EXPRESSIBLE (debounce intent is not syntactic; any `setTimeout` match is mostly legit)
- fg:21 no className on shared components: NOT-EXPRESSIBLE (needs import resolution to know the element comes from the shared package)
- fg:71 no router hooks in modules: HOOK-ONLY (already in scripts/check-ts-core.sh (`next/router|navigation` import under `*/modules/*`); banned only inside the modules folder)
- fg:218 raw Tailwind spacing: IMPLEMENTED(biome-plugins/no-raw-tailwind-spacing.grit (className string literals only; `cn()`/template literals not covered))
- fg:219 arbitrary sizing: IMPLEMENTED(biome-plugins/no-arbitrary-tailwind-size.grit (className string literals only))
- fg:266 default gray hexes: IMPLEMENTED(biome-plugins/no-hex-color-literal.grit (every hex-color string, warn; cannot tell default grays from other hexes; exempt the token file via overrides))
- fg:274 literal motion durations: IMPLEMENTED(biome-plugins/no-literal-motion-duration.grit (`duration-NNN` in JSX strings, `duration: <number>` properties))
- fg:137 USE_MOCK_DATA toggle: IMPLEMENTED(biome-plugins/no-use-mock-data-toggle.grit (identifier, reference, `process.env.` member; not string contents))
- fg:146 .parse() in command files: HOOK-ONLY (already in scripts/check-ts-core.sh; scoped to `submit-*.ts(x)`)
- fg:147 inline query keys: IMPLEMENTED(biome-plugins/no-inline-query-key.grit (`queryKey: [` property; exempt `*.qk.*` via overrides))
- fg:74 form.trigger() after reset: NOT-EXPRESSIBLE (order-in-window across statements; a Grit sibling-sequence match is not reliable)
- fg:254 enabled gated on isValid alone: IMPLEMENTED(biome-plugins/no-enabled-on-is-valid.grit (`enabled: isValid` / `enabled: x.isValid`))
- fg:75 nullable in form schema: HOOK-ONLY (`.nullable()` is legit outside `use-*-form.ts`)
- zod read schemas never optional: HOOK-ONLY (`.optional()` is legit outside `get-*.ts(x)` query files)
- fg:241 title: in story meta: HOOK-ONLY (already in scripts/check-ts-core.sh; scoped to `*.stories.tsx`)
- fg:240 play must not assert: IMPLEMENTED(biome-plugins/no-expect-in-story-play.grit (property named `play` containing `expect(...)`))
- fg:236 every page/container has a story: HOOK-ONLY (sibling-file existence check; filesystem, no AST)
- tg:36 no render-only smoke tests: IMPLEMENTED(biome-plugins/no-render-smoke-test-name.grit (`it|test("renders...")`, warn; name heuristic))
- tg:38 timeout without WHY: HOOK-ONLY (needs the previous-line comment; comments are invisible to Grit)
- tg:42 spec file named for mechanism/ticket: HOOK-ONLY (filename regex, no AST)
- ta:9 interaction assertions: IMPLEMENTED(biome-plugins/no-called-with-assertion.grit (`toHaveBeenCalledWith`/`LastCalledWith`/`NthCalledWith`, warn))
- tg:39 silent-pass guard breadth: IMPLEMENTED(biome-plugins/no-silent-pass-catch.grit (any `.catch(() => false|true|undefined)`, warn; narrow locator form stays in the hook))
- cs:10 block/JSDoc comments over 2 lines: HOOK-ONLY (comments are not AST nodes; awk over the file)
- cs:8 history tags in comments: HOOK-ONLY (comments are not AST nodes; regex over comment text)
- cs:9 section scaffolding comments: HOOK-ONLY (comments are not AST nodes; regex over comment text)
- cs:20 approved cast without invariant comment: NOT-EXPRESSIBLE (needs adjacency to a comment, invisible to Grit (casts themselves are no-as-cast.grit))
- cs:17 enum type via z.infer: IMPLEMENTED(biome-plugins/no-enum-type-from-z-infer.grit)
- cs:18 named single-use z.enum schema: NOT-EXPRESSIBLE ('single-use' needs a cross-file usage count)
- cs:22 ALL_CAPS list: IMPLEMENTED(biome-plugins/no-screaming-case-list.grit (array / `as const` array initializers))
- cs:23 camelCase numeric constant: IMPLEMENTED(biome-plugins/no-camelcase-numeric-constant.grit (exported number literal only; all-numeric objects not covered))
- cs:29 original/display wrapper: IMPLEMENTED(biome-plugins/no-original-display-wrapper.grit (object literal with both keys))
- cs:48 UI nouns in data names: HOOK-ONLY (`card`/`row`/`badge` keys are legit in component props; only banned in glossary/schema/constants files)
- fg:22 ad hoc svg imports: IMPLEMENTED(biome-plugins/no-svg-import.grit)
- fg:28 Link with onClick and no href: IMPLEMENTED(biome-plugins/no-link-onclick-without-href.grit (element named `Link`))
- fg:27 onClick navigate: IMPLEMENTED(biome-plugins/no-onclick-navigate.grit (`router.push|replace(...)`, `navigate(...)` inside an onClick value))
- fg:183 module-level mutable state: IMPLEMENTED(biome-plugins/no-module-level-let.grit (top-level `let`; `useSyncExternalStore` not covered))
- ux:34 fields.update(): IMPLEMENTED(biome-plugins/no-fields-update.grit (receiver literally named `fields`))
- fg:188 Sentry.capture in app code: IMPLEMENTED(biome-plugins/no-sentry-capture.grit (exempt the adapter via overrides))
- tg:25 vi.mock of own modules: EXISTS-AS-PREREQ (plugins/leo-guardians/prereqs/templates/biome-no-mock-own-modules; moving it into the default Pack is a manifest decision, out of scope here)
- ta:18 observability assertions: EXISTS-AS-PREREQ (plugins/leo-guardians/prereqs/templates/biome-no-observability-assertions; moving it into the default Pack is a manifest decision, out of scope here)

## Hardened existing rules

- no-single-letter-identifier: now matches only bindings through direct parents (variable declarator, formal parameter, rest parameter, catch parameter, single-identifier arrow parameter, identifiers inside object/array destructuring patterns). Class, function, type and interface names, object keys and JSX tags are no longer flagged. Residual gap: a class/function declared inside a destructuring default value would still be flagged.
- no-as-cast: now also catches the angle-bracket form `<T>x` in .ts files (Biome parses it as TsTypeAssertionExpression); `as const`, `<const>x` and `as const satisfies X` stay exempt (the cast target of the inner expression is `const`). Not expressible: casts in .tsx files are `as` only (angle brackets are JSX there), so nothing is lost.
- no-switch-without-default: unchanged.

## Grit lessons recorded while writing these

- Regex patterns (`r"..."`) match the whole node text, so an unanchored suffix needs a `.*` prefix; identifier nodes carry trailing whitespace, so end with `\s*`.
- Field names are not always the grammar names: `TsTypeAliasDeclaration(binding_identifier = ...)`, `TsTypeAssertionExpression(ty = ...)`; the `pattern =` field of object/array binding pattern elements does not compile. `JsModule(items = ...)` never matched; use `not within` on block constructs instead.
- `test.sh` also runs `bad.tsx`/`good.tsx` fixtures when present (JSX rules).
