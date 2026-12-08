# Reverse coverage audit: frontend and shared rules vs leo-coding-preferences plugin

Source: plannix/.claude/rules/{frontend-guidelines (fg), codestyle-guidelines (cs), testing-guidelines (tg), testing-assertions (ta), ux-guidelines (ux), nextjs-guidelines (nx), tracking (tr), email-templates (em), sandbox (sb), skill-installation (si)}.md. The `source` column holds source line numbers.

Plugin path abbreviations: RC = skills/react-components/references; other skill paths are relative to skills/. `rules/core.md` is the always-loaded core. Hook = scripts/check-ts-core.sh. Pack = the 10 default biome-plugins/*.grit. Prereq = plugins/leo-guardians/prereqs/templates grit rules installed on demand by the bootstrap skill, so ENFORCED only once installed.

| id | source | rule | status | plugin location | note |
|---|---|---|---|---|---|
| FE-001 | fg:16 | Visual values only from DESIGN.md "today in code" sections | PORTED | RC/leo-design-tokens-and-layout.md §Tailwind token traps ("Visual values come only from the shipped leo-design doc") |  |
| FE-002 | fg:16 | "Decided, rolling out" rows ship only in a whole-app PR naming decision ID | PARTIAL | RC/leo-design-tokens-and-layout.md §Tailwind token traps | Off-limits-until-shipped kept; the whole-app-PR / decision-ID (Migration Rule) mechanism lost |
| FE-003 | fg:16 | Redesigned pages behind flags.redesign2026, sibling -2026 folder, no v2 shared copy | DROPPED-PLANNIX | - | Redesign-flag mechanism is Plannix-only |
| FE-004 | fg:16 | New leo-design decision lands in DESIGN.md in same PR as tokens/components | MISSING | - | Portable "leo-design doc updated with the tokens PR" rule not carried; no stated reason |
| FE-005 | fg:11-14 | Enforceable slices live in Biome, pruned from prose once linted | DROPPED-PLANNIX | - | Repo doc-governance note only |
| FE-006 | fg:20 | No redundant information; cut elements restating a neighbour | PORTED | react-components/SKILL.md §Core rules |  |
| FE-007 | fg:21 | Shared components do not accept className; use variants, wrapper for layout | PORTED | RC/components.md §Shared primitives |  |
| FE-008 | fg:22 | Icons only from the shared icon registry | PORTED | RC/components.md §Displaying numbers and money (last bullet) | Nucleo/setup doc path dropped, fine |
| FE-009 | fg:23 | Encapsulate URLs and translations inside components, not props | PORTED | RC/components.md §Surface and markup |  |
| FE-010 | fg:24 | Typed *.glossary.ts keys; never inline t("glossary:...") strings | PARTIAL | storybook-and-i18n/SKILL.md §Copy / i18n | Typed glossary const kept; "never inline the namespaced key string at call sites" lost |
| FE-011 | fg:25 | Wrap all user-facing strings in t(), even single-language | PORTED | storybook-and-i18n/SKILL.md §Copy / i18n |  |
| FE-012 | fg:26 | Link component takes no className; wrap in div for layout classes | PORTED | RC/components.md §Shared primitives (variants-not-className bullet) |  |
| FE-013 | fg:27 | Navigation button wraps Button in Link href, not onClick navigate | PORTED | react-components/SKILL.md §Core rules (Semantic HTML bullet) |  |
| FE-014 | fg:28 | Link with only onClick is a button | PORTED | react-components/SKILL.md §Core rules (Semantic HTML bullet) |  |
| FE-015 | fg:28 | Inline text-link button recipe: link_brand_primary, size auto, padding none | DROPPED-PLANNIX | - | fe-common Button variant API |
| FE-016 | fg:29 | Semantic HTML: ul/li, header/footer, not div | PORTED | react-components/SKILL.md §Core rules |  |
| FE-017 | fg:30 | Modal/sheet components take XXXOverlay suffix, file and folder too | PORTED | react-components/SKILL.md §Core rules |  |
| FE-018 | fg:31 | Multi-step overlays hoist ONE shell at wizard container; steps render body only | PORTED | RC/components.md §Surface and markup |  |
| FE-019 | fg:31 | Existing per-step-shell overlays are not refactored unasked | PORTED | RC/components.md §Surface and markup |  |
| FE-020 | fg:32 | Check shared constants package before defining new types | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-021 | fg:32 | Cross-package shared constants never duplicated with keep-in-sync comments | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-022 | fg:33 | px-const string enum values are snake_case, not kebab-case | PORTED | RC/components.md §Surface and markup |  |
| FE-023 | fg:35 | Don't pass whole query objects as props; pass query.data.results | PORTED | react-components/SKILL.md §Core rules |  |
| FE-024 | fg:36 | Dumb components receive data as props, not internal hooks | PORTED | react-components/SKILL.md §Core rules |  |
| FE-025 | fg:37 | Specialized components take no discriminator props | PORTED | RC/components.md §Props and responsibilities |  |
| FE-026 | fg:39 | Domain decisions in a hook or query-decided attribute, never in JSX | PORTED | react-components/SKILL.md §Core rules |  |
| FE-027 | fg:40 | Extract a component only for Storybook states or reusable UX pattern | PORTED | react-components/SKILL.md §Core rules |  |
| FE-028 | fg:40 | Keep container half of Container/Presentational pair as test seam | PORTED | RC/components.md §Props and responsibilities |  |
| FE-029 | fg:41 | Never extract shared *FormBody across sheet and inline-add; share schema/resolver only | PORTED | RC/components.md §Props and responsibilities |  |
| FE-030 | fg:42 | Render numbers with shared NumberText, bare fmt utils only for plain strings | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-031 | fg:43 | Money flows raw from BE; FE approximates at display boundary | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-032 | fg:43 | Approximation marker only when rounding changed the value | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-033 | fg:43 | Cost figures stay exact, not approximated | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-034 | fg:43 | Approximation tier table (1M/100k/1k rounding steps) | DROPPED-PLANNIX | - | Plannix NumberText tier table |
| FE-035 | fg:44 | Shared date/currency/percent utils live in shared utils, not inline | PORTED | RC/components.md §Surface and markup |  |
| FE-036 | fg:47 | Search fe-common before building list/card/layout primitive | PORTED | RC/components.md §Shared primitives |  |
| FE-037 | fg:47 | RecordList (aging items={}) is not a pattern to copy | DROPPED-PLANNIX | - | Names a Plannix component |
| FE-038 | fg:48 | Standalone divider is Separator; element's own edge is raw border | PORTED | RC/components.md §Shared primitives |  |
| FE-039 | fg:48 | Never hand-roll standalone line as bordered spacer div | PORTED | RC/components.md §Shared primitives |  |
| FE-040 | fg:48 | Separator inline label prop replaces manual flex-border-Typography sandwich | DROPPED-PLANNIX | - | fe-common Separator API |
| FE-041 | fg:49 | Repeating row dividers use list primitive (LineSeparatedList), never interleaved Separator | PORTED | RC/components.md §Shared primitives |  |
| FE-042 | fg:50 | Header/section underline stays a border on the header | PORTED | RC/components.md §Shared primitives (edge-of-existing-element test) |  |
| FE-043 | fg:51 | Component's own outline: prefer component variant (Card border_size) over raw class | MISSING | - | Portable "variant before raw class for own perimeter"; implied by variants rule but not stated |
| FE-044 | fg:53 | Test: new sibling line = Separator; edge of existing thing = border | PORTED | RC/components.md §Shared primitives |  |
| FE-045 | fg:54 | Collections render compound List/List.Item, not items={[]} or hand-listed children | PORTED | RC/components.md §Shared primitives |  |
| FE-046 | fg:54 | Compound shape applied uniformly, incl. collections of one and nested lists | PORTED | RC/components.md §Shared primitives |  |
| FE-047 | fg:55 | Reusable primitive carries zero domain knowledge, named for what it is | PORTED | react-components/SKILL.md §Core rules |  |
| FE-048 | fg:56 | List primitive emits actions; section owns editingId and sheet | PORTED | RC/components.md §Shared primitives |  |
| FE-049 | fg:57 | Footer is chrome of its container: compound slot or inline <footer> | PORTED | RC/components.md §Shared primitives |  |
| FE-050 | fg:58 | variant only for pure density; structural divergence = two named components | PORTED | RC/components.md §Shared primitives |  |
| FE-051 | fg:59 | Promote to fe-common only when a second unrelated domain needs it | PORTED | RC/components.md §Shared primitives |  |
| FE-052 | fg:60 | Form fields via shared TextField/NumberField/etc, never raw input/select/label | PORTED | RC/components.md §Shared primitives |  |
| FE-053 | fg:61 | Money amount + currency is one MoneyField, never NumberField + CurrencyField | PORTED | RC/components.md §Displaying numbers and money |  |
| FE-054 | fg:62 | Tables use shared Table, never raw table/thead/tbody | PORTED | RC/components.md §Shared primitives |  |
| FE-055 | fg:62 | Tables built on @tanstack/react-table with createColumnHelper | MISSING | - | Library choice is portable but not stated; may be intentional Plannix-only |
| FE-056 | fg:62 | useUrlTableState / useTableState / usePreferredColumnVisibility state hooks | DROPPED-PLANNIX | - | fe-common hook names |
| FE-057 | fg:63 | Debounce with useDebounceCallback, never setTimeout + useRef chains | PORTED | RC/components.md §Shared primitives |  |
| FE-058 | fg:64 | Per-row inline selection via DropdownMenu, no raw select in a table cell | PORTED | RC/components.md §Shared primitives |  |
| FE-059 | fg:65 | Table-cell NumberField hosts per-cell useForm, watch, debounced persist | PORTED | RC/components.md §Shared primitives |  |
| FE-060 | fg:66 | Integer placeholders use string placeholder, not placeholderNumber | DROPPED-PLANNIX | - | fe-common NumberInput quirk |
| FE-061 | fg:67 | Text-link CTA recipe; Alert has no cta prop, put CTA inline in content | DROPPED-PLANNIX | - | fe-common Button/Alert API |
| FE-062 | fg:71 | Routing layer owns routing, query params, auth; modules own UI+logic | PORTED | react-components/SKILL.md §Core rules; nextjs/SKILL.md |  |
| FE-063 | fg:71 | A module never imports a router hook; takes resolved value as prop | PORTED | react-components/SKILL.md §Core rules |  |
| FE-064 | fg:72 | Navigation via onBack-style callback props; no hardcoded URLs in modules | PORTED | RC/page-architecture.md §Routing split |  |
| FE-065 | fg:73 | Prop seeding state goes in useState initializer/defaultValues, no useEffect copy | PORTED | react-components/SKILL.md §Core rules |  |
| FE-066 | fg:74 | Async-resolved data: form.reset(data) in useEffect([data, form]) | PORTED | RC/forms-and-validation.md §State and mapping |  |
| FE-067 | fg:74 | Do NOT form.trigger() after reset | PORTED | RC/forms-and-validation.md §State and mapping |  |
| FE-068 | fg:75 | Form values never nullable; mapper null->undefined in, undefined->null out | PORTED | RC/forms-and-validation.md §State and mapping; zod-schemas §Optional vs nullable |  |
| FE-069 | fg:76 | Read/display props mirror read shape: required nullable prop, not optional | PORTED | RC/forms-and-validation.md §State and mapping |  |
| FE-070 | fg:77 | Multi-step flows: single route, orchestrator + steps | PORTED | RC/page-architecture.md §Routing split |  |
| FE-071 | fg:77 | 10+ step independent-submit wizards may use one route per step | PORTED | RC/page-architecture.md §Routing split |  |
| FE-072 | fg:78 | Forms: <Form> provider + inner native <form onSubmit=handleSubmit> | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-073 | fg:78 | useForm + Zod for all forms, schema at module level | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-074 | fg:78 | GDPR checkbox z.literal(true) with false as unknown as true | DROPPED-PLANNIX | - | Cast contradicts no-cast rule; GDPR-specific |
| FE-075 | fg:79 | Container + Presentational in same file; stories target presentational | PORTED | react-components/SKILL.md §Core rules |  |
| FE-076 | fg:80 | Presentational is <Name>, container <Name>Container, pages import container | PORTED | react-components/SKILL.md §Core rules |  |
| FE-077 | fg:81-84 | Export <Name>Props; ContainerProps = Omit<...>; container declared first | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-078 | fg:85 | Prefill prop is `data`, read-shape typed; mapping lives in the form hook | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-079 | fg:86 | onSubmit that maps before mutate is a named function, not inline arrow | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-080 | fg:87 | Unshared form->command mapper inlined in each submit handler | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-081 | fg:88 | Non-trivial optimistic mapper = static method on shared class, pure params | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-082 | fg:88 | Call the static mapper inline at each site, never a container-local toRow wrapper | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-083 | fg:89 | Extract use-<section>-form.ts when superRefine or support-fn defaults appear | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-084 | fg:90-93 | Form schema at top of section file; FormSchema/FormValues naming | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-085 | fg:94 | Form schema intentionally separate from wire schema; container maps | PORTED | zod-schemas/SKILL.md §Entity schema pair (form = third independent shape) |  |
| FE-086 | fg:95 | Form schemas declare fields required even if BE accepts .partial() | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-087 | fg:96 | Object-level superRefine silently skipped when a base field aborts parse | PORTED | RC/forms-and-validation.md §Validation placement |  |
| FE-088 | fg:97 | Single-field rule lives in the field's own chain, not superRefine | PORTED | RC/forms-and-validation.md §Validation placement |  |
| FE-089 | fg:98 | Whole-array rule is a field-level .refine on the array | PORTED | RC/forms-and-validation.md §Validation placement |  |
| FE-090 | fg:99 | Cross-field rule in superRefine; shared refine<Entity>(item,ctx,prefix) for add/submit | PORTED | RC/forms-and-validation.md §Validation placement |  |
| FE-091 | fg:100 | Schema with translated messages is a t-taking factory | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-092 | fg:100 | Copy-holding option-array builders become factories the same way | PORTED | RC/forms-and-validation.md §Setup |  |
| FE-093 | fg:101 | Every addIssue/refine path needs a component rendering that path | PORTED | RC/forms-and-validation.md §Validation placement; ux-principles §Forms |  |
| FE-094 | fg:102 | Section components render only the form (Layout > Form > form > fields) | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-095 | fg:103 | The page IS the container; no generic SectionContainer indirection | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-096 | fg:103 | Page fans out via Record<Id, (navigate)=>ReactElement> registry | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-097 | fg:104 | Inline single-consumer hook/helper/component unless it names a concept | PORTED | react-components/SKILL.md §Core rules |  |
| FE-098 | fg:105 | Nav/section constants carry their own url, no sectionHref lookup | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-099 | fg:106 | Surface folders mirror the page they back, not a _common bucket | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-100 | fg:107 | URL config keys use snake_case | DROPPED-PLANNIX | - | Plannix urls config object |
| FE-101 | fg:108 | Feature flags via useFlags(); add key to flagsIds | DROPPED-PLANNIX | - | Plannix flags module |
| FE-102 | fg:109 | Page guards via BlockConditionBasedGate, stacked inline, no per-feature wrappers | DROPPED-PLANNIX | - | Plannix gate component |
| FE-103 | fg:110 | Gate conditions nullish-safe: flags?.foo === false; pair permission with !isLoading | PORTED | RC/page-architecture.md §Routing split |  |
| FE-104 | fg:111 | Permission gates use module names via permissionModules registry | DROPPED-PLANNIX | - | Plannix permission model |
| FE-105 | fg:112 | No role-based gates; permissions govern feature access | DROPPED-PLANNIX | - | Plannix role taxonomy |
| FE-106 | fg:113 | Index/redirect pages wait for dependencies (null/spinner while loading) | PORTED | RC/page-architecture.md §Routing split |  |
| FE-107 | fg:114 | No NEXT_PUBLIC_ENV_STAGE==="production" check behind a flag gate | DROPPED-PLANNIX | - | Plannix env var and flag setup |
| FE-108 | fg:115 | Data logic in hooks/query select, not component bodies | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-109 | fg:116 | useQuery with enabled for reads; useMutation only for writes | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-110 | fg:117 | Component owns state (useState); hook receives it as param | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-111 | fg:118 | Co-locate schemas and hooks; no schema.ts or lib/ | PORTED | RC/page-architecture.md §Containers and presentationals |  |
| FE-112 | fg:122 | Multi-feature module: one folder per feature plus _common | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-113 | fg:122 | Feature sub-components in <feature>/_common/components, never module-root _common | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-114 | fg:126 | Read-model type used by 2+ files across FE/BE seam in _common/schemas, hand-written TS type | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-115 | fg:126 | One-consumer type stays co-located; no speculative pre-split | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-116 | fg:127 | Form Zod schema, validation, mappers stay in use-<section>-form.ts | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-117 | fg:128 | Picker/option constants get own file, not folded into form schema | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-118 | fg:129 | Derived/scored business logic is output-layer, beside its renderer | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-119 | fg:131 | Import shared enum directly; single shared narrowed export at 2+ consumers | PORTED | RC/page-architecture.md §Module and folder structure |  |
| FE-120 | fg:135 | Shared feature queries/commands live in feature api/ folder, not under a component | PORTED | react-query-and-forms/SKILL.md §Layout and ownership |  |
| FE-121 | fg:136 | One folder per query: get-<name>.tsx hook + get-<name>.mock.tsx | PORTED | react-query-and-forms/SKILL.md §Layout and ownership |  |
| FE-122 | fg:137 | Queries real-fetch via validated fetch + useQuery + zod output schema | PORTED | react-query-and-forms/SKILL.md §Queries and types |  |
| FE-123 | fg:137 | No module-level USE_MOCK_DATA toggle; mocking is the network layer's job | PORTED | react-query-and-forms/SKILL.md §Queries and types; testing/SKILL.md §Mocks and seams |  |
| FE-124 | fg:138 | Zod schema + GetXOutput type live in hook file, mock typed as GetXOutput | PORTED | react-query-and-forms/SKILL.md §Queries and types |  |
| FE-125 | fg:139 | Mock sits beside its hook as get-x.mock.ts, never a mocks/ folder | PORTED | react-query-and-forms/SKILL.md §Queries and types |  |
| FE-126 | fg:139 | Non-fetch mocks sit beside what they stand in for | PORTED | react-query-and-forms/SKILL.md §Queries and types |  |
| FE-127 | fg:140 | Consumers index the output type for element shapes, no standalone element type | PORTED | react-query-and-forms/SKILL.md §Queries and types |  |
| FE-128 | fg:141 | Query response keys snake_case, matching wire | PORTED | react-query-and-forms/SKILL.md §Response shape |  |
| FE-129 | fg:141 | RHF form field names snake_case so submit mapper is pass-through | PORTED | react-query-and-forms/SKILL.md §Response shape |  |
| FE-130 | fg:142 | Widget-shaped response splits root keys from per-widget keys | PORTED | react-query-and-forms/SKILL.md §Response shape |  |
| FE-131 | fg:143 | No field reachable elsewhere in same response | PORTED | react-query-and-forms/SKILL.md §Response shape |  |
| FE-132 | fg:144 | A domain rename applies everywhere, not only at the wire boundary | PORTED | react-query-and-forms/SKILL.md §Response shape |  |
| FE-133 | fg:145 | Prototype fake backend has its own rules file | DROPPED-PLANNIX | - | Sandbox prototype backend |
| FE-134 | fg:146 | Commands flat as submit-<name>.tsx: no mock, response schema, or .parse() | PORTED | react-query-and-forms/SKILL.md §Layout and ownership, §Queries and types |  |
| FE-135 | fg:147 | Cache keys from one <module>.qk factory; mutations invalidate affected keys | PORTED | react-query-and-forms/SKILL.md §Layout and ownership |  |
| FE-136 | fg:148 | Orchestrator hooks in _common/hooks/use-<name>; BE does not know UX flow | PORTED | react-query-and-forms/SKILL.md §Layout and ownership |  |
| FE-137 | fg:149 | Calculation over ONE query's data is the backend read model's job | PORTED | react-query-and-forms/SKILL.md §Layout and ownership | Qualified "when you own the backend read model"; labels-only exception kept |
| FE-138 | fg:150 | No backend awareness of UX flow; FE decides next step | PORTED | react-query-and-forms/SKILL.md §Layout and ownership |  |
| FE-139 | fg:154-174 | Optimistic update: cancel, snapshot, write, rollback on error, invalidate on settle | PORTED | react-query-and-forms/SKILL.md §Optimistic updates (code kept) |  |
| FE-140 | fg:174 | Multiple caches: repeat the dance per cache in Promise.all | PORTED | react-query-and-forms/SKILL.md §Optimistic updates |  |
| FE-141 | fg:178 | Mutation toasts via shared helper, never hand-rolled useState/setTimeout | PORTED | react-query-and-forms/SKILL.md §Mutation toasts; prereq notifier |  |
| FE-142 | fg:178 | onSuccess and onError toasts mandatory; onMutate info toast optional | PORTED | react-query-and-forms/SKILL.md §Mutation toasts |  |
| FE-143 | fg:182 | Cross-tree state+actions = Context with throwing use<Name>Context | PORTED | RC/page-architecture.md §Contexts |  |
| FE-144 | fg:182 | A hook wrapping useRouter/useState without cross-tree sharing stays plain hook | PORTED | RC/page-architecture.md §Contexts |  |
| FE-145 | fg:183 | No module-level mutable state; use Provider-owned ref/state | PORTED | RC/page-architecture.md §Contexts |  |
| FE-146 | fg:183 | Prefer context over useSyncExternalStore | PORTED | RC/page-architecture.md §Contexts |  |
| FE-147 | fg:184 | Register every new Context in shared test/Storybook provider wrapper | PORTED | RC/page-architecture.md §Contexts; prereq test-providers (detect-only) |  |
| FE-148 | fg:188 | Report via injected Logger, never Sentry.capture* directly | PORTED+ENFORCED | react-query-and-forms/SKILL.md §Error reporting; prereq biome-no-vendor-sdk-import | Grit rule is ASK-mode prereq, not in default pack |
| FE-149 | fg:188 | Plain functions take logger param, never inside serialised payload object | PORTED | react-query-and-forms/SKILL.md §Error reporting |  |
| FE-150 | fg:188 | Next API route builds new SentryLogger() at its entry | DROPPED-PLANNIX | - | Plannix Next API route detail |
| FE-151 | fg:188 | Tests wrap LoggerContext with RecordingLogger and assert on entries | PORTED | react-query-and-forms/SKILL.md §Error reporting; prereq fe-logger-context |  |
| FE-152 | fg:189 | Exempt Sentry boundary files (adapter, fetch reporter, _app, setUser) | PORTED | react-query-and-forms/SKILL.md §Error reporting |  |
| FE-153 | fg:193 | No hardcoded user-facing strings; everything through t() | PORTED | storybook-and-i18n/SKILL.md §Copy / i18n |  |
| FE-154 | fg:194 | Module copy in one typed module glossary const | PORTED | storybook-and-i18n/SKILL.md §Copy / i18n |  |
| FE-155 | fg:195 | Glossary values may stay literal Italian until keys land (next-translate fallback) | DROPPED-PLANNIX | - | Italian/next-translate fallback |
| FE-156 | fg:196 | Don't store labels inside nav/data constants | PORTED | storybook-and-i18n/SKILL.md §Copy / i18n |  |
| FE-157 | fg:202 | Cross-cutting type->label maps go in shared constants glossary, satisfies Record | PORTED | storybook-and-i18n/SKILL.md §Glossary scoping |  |
| FE-158 | fg:202 | Tier test is where the TYPE lives, not who renders it | PORTED | storybook-and-i18n/SKILL.md §Glossary scoping |  |
| FE-159 | fg:203 | Module-scoped copy in module-root glossary; no per-section glossary files | PORTED | storybook-and-i18n/SKILL.md §Glossary scoping |  |
| FE-160 | fg:204 | Static maps reused by 2+ components go to sibling constants; don't extract re-keying maps | PORTED | storybook-and-i18n/SKILL.md §Glossary scoping |  |
| FE-161 | fg:205 | Don't wrap an existing shared key (back/cancel/save) in a local glossary | PORTED | storybook-and-i18n/SKILL.md §Glossary scoping |  |
| FE-162 | fg:209 | Nav list starts minimal: Links + aria-current, no badges/progress/navigate prop | PORTED | RC/page-architecture.md §Nav / list components |  |
| FE-163 | fg:209 | Each app uses its own router Link | PORTED | nextjs/SKILL.md |  |
| FE-164 | fg:217 | Colors from project token set only (px2-*) | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-165 | fg:217 | Text hierarchy tokens default/secondary/muted/subtle; disabled never for readable text | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-166 | fg:218 | Spacing uses semantic tokens, never raw numeric Tailwind utilities | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-167 | fg:218 | Spacing scale values xxs..5xl | DROPPED-PLANNIX | - | Plannix token scale |
| FE-168 | fg:219 | Sizing named tokens, never arbitrary max-w-[560px] | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-169 | fg:220 | Typography always with preset; never size/weight | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-170 | fg:220 | colorScheme only for semantic overrides | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-171 | fg:221 | Interactive state selectors use ToggleGroup/RadioGroup | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-172 | fg:222 | Dates via date-fns format(); never toLocaleDateString() | PORTED+ENFORCED | RC/leo-design-tokens-and-layout.md §Tokens; biome-plugins/no-locale-string-methods.grit; scripts/check-ts-core.sh |  |
| FE-173 | fg:226 | New pages declare layout wrapper (getLayout -> ActiveUserLayout) | PORTED | RC/leo-design-tokens-and-layout.md §Layout | Component name generalized |
| FE-174 | fg:227 | router.back() only when history guaranteed; give fallback URL | PORTED | RC/page-architecture.md §Routing split; nextjs/SKILL.md |  |
| FE-175 | fg:231 | Never modify shadcn primitives; neutralize in fe-common wrapper | PORTED | storybook-and-i18n/SKILL.md §shadcn primitives |  |
| FE-176 | fg:232 | tw-merge override needs same breakpoint (sm:max-w-none) | PORTED | storybook-and-i18n/SKILL.md §shadcn primitives |  |
| FE-177 | fg:236 | Every page/container gets .stories.tsx; no API calls, mock data only | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-178 | fg:237 | Story mock data uses valid enum members | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-179 | fg:238 | Typesafe defaultProps; each story spreads and overrides | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-180 | fg:239 | Check Storybook preview before adding local Provider wrappers | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-181 | fg:240 | Interaction tests in co-located *.ct.test.tsx via composeStories; stories args only | PORTED | storybook-and-i18n/SKILL.md §Storybook; testing/SKILL.md §Layers |  |
| FE-182 | fg:240 | play may drive a story to a UI state, never asserts | PORTED | storybook-and-i18n/SKILL.md §Storybook; testing/SKILL.md §Layers |  |
| FE-183 | fg:240 | Overlay-opening play stories tagged overlay-state | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-184 | fg:240 | Test behaviors (gates, visibility, callbacks) not renders | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-185 | fg:240 | Routed page behavior in e2e; its CT keeps validation gates + CT-only states | PORTED | storybook-and-i18n/SKILL.md §Storybook; testing/references/layers-and-e2e.md §Layer gate |  |
| FE-186 | fg:241 | No title: in story meta; auto-title from path | PORTED | storybook-and-i18n/SKILL.md §Storybook |  |
| FE-187 | fg:242 | @storybook/addon-mcp tools for write-preview-test loop | DROPPED-PLANNIX | - | Repo ports and .mcp.json |
| FE-188 | fg:246 | Max ~500 lines per component; section blocks are extraction candidates | PORTED | react-components/SKILL.md §Core rules |  |
| FE-189 | fg:247 | Trust framework: no click-dedupe refs, remount effects, "in case" guards | PORTED | react-components/SKILL.md §Core rules |  |
| FE-190 | fg:248 | No `void` operator rule (cross-referenced to codestyle) | MISSING | - | Referenced but not present in codestyle-guidelines.md (dangling); content unknown |
| FE-191 | fg:248 | "Extract-and-grep" rule (cross-referenced to codestyle) | MISSING | - | Referenced but not present in codestyle-guidelines.md (dangling); content unknown |
| FE-192 | fg:252 | No useCallback/useMemo without justification | PORTED | react-components/SKILL.md §Core rules |  |
| FE-193 | fg:253 | No form.watch()/form.formState.*; use useWatch/useFormState/getValues | PORTED+ENFORCED | react-components/SKILL.md §Core rules; scripts/check-ts-core.sh (form.watch/formState) |  |
| FE-194 | fg:254 | useFormState().isValid lags useWatch; gate enabled on derived predicate | PORTED | RC/react19-and-traps.md |  |
| FE-195 | fg:258 | Inspect live DOM/computed styles before grepping CSS for layout bugs | PORTED | RC/react19-and-traps.md §Debugging UI and layout bugs |  |
| FE-196 | fg:258 | sr-only radio/checkbox intercepts clicks, creates phantom scroll | PORTED | RC/react19-and-traps.md §Debugging UI and layout bugs |  |
| FE-197 | fg:260 | Layout fix removes only offending space; never delete copy/tests | PORTED | RC/react19-and-traps.md §Debugging UI and layout bugs |  |
| FE-198 | fg:264 | SILENT_FAILURE_TRAPS.md pointer | DROPPED-PLANNIX | - | Repo doc pointer |
| FE-199 | fg:266 | Neutral palette is project's own, not default Tailwind Gray hexes | PORTED | RC/leo-design-tokens-and-layout.md §Tailwind token traps |  |
| FE-200 | fg:267 | Undefined colour utility emits no rule (inert, uncaught by tsc/lint) | PORTED | RC/leo-design-tokens-and-layout.md §Tailwind token traps |  |
| FE-201 | fg:268 | Theme namespace reset reroutes max-w-2xl/text-2xl to spacing/no rule | PORTED | RC/leo-design-tokens-and-layout.md §Tailwind token traps |  |
| FE-202 | fg:269 | Fields match Buttons' radius; wrapper must override shadcn rounded-lg | PORTED | RC/leo-design-tokens-and-layout.md §Tokens |  |
| FE-203 | fg:270 | Feedback surfaces -600 on -100 knowingly below WCAG AA; don't "fix" | PORTED | RC/leo-design-tokens-and-layout.md §Tailwind token traps |  |
| FE-204 | fg:270 | -700 step for interactive semantics; keep error_secondary equal to error | DROPPED-PLANNIX | - | Plannix token-step decisions |
| FE-205 | fg:274 | Time motion with tokens, never literal; nothing above 280ms | PORTED | RC/leo-design-tokens-and-layout.md §Motion |  |
| FE-206 | fg:274 | Animate transform/opacity only | PORTED | RC/leo-design-tokens-and-layout.md §Motion |  |
| FE-207 | fg:274 | Reduced motion: CSS global guard, Motion components gate on hook | PORTED | RC/leo-design-tokens-and-layout.md §Motion |  |
| FE-208 | fg:275 | Page loading belongs to router; no in-page skeleton for awaited data | PORTED | RC/leo-design-tokens-and-layout.md §Motion |  |
| FE-209 | fg:275 | Non-awaited section reserves final size and fades in at 150ms | PORTED | RC/leo-design-tokens-and-layout.md §Motion |  |
| FE-210 | fg:275 | Stagger only rare moments, never a daily page | PORTED | RC/leo-design-tokens-and-layout.md §Motion |  |
| FE-211 | cs:7 | Default to zero comments; only for a non-obvious why | PORTED | rules/core.md (Comments) |  |
| FE-212 | cs:8 | No history in comments (previously/formerly/phase tags) | PORTED+ENFORCED | rules/core.md; scripts/check-ts-core.sh | Hook greps previously/formerly/used to/no longer/migration step only; phase tags (C4), "scheduled for deletion" not caught |
| FE-213 | cs:8 | One-line history allowed only when it is the reason for a live constraint | MISSING | - | Narrow carve-out absent; core says "never history" |
| FE-214 | cs:8 | Delete history comments you find while editing nearby | MISSING | - | Clean-as-you-go duty not carried |
| FE-215 | cs:9 | Delete process-narration on sight (diff-narration, restatement, work-marking, scaffolding, hedging) | PARTIAL | rules/core.md ("never narration of the diff") | Five named categories and "on sight, incl. nearby code" lost; only diff narration kept |
| FE-216 | cs:10 | No comment longer than 2 lines (//, /* */, JSDoc alike) | PORTED+ENFORCED | rules/core.md; scripts/check-ts-core.sh | Hook only detects 3+ consecutive // lines; block and JSDoc comments not checked |
| FE-217 | cs:10 | Longer prose goes to an architecture doc with one-line pointer; docs under .docs/raw-sources | DROPPED-PLANNIX | - | Doc-location convention repo-specific; hook text keeps generic pointer advice |
| FE-218 | cs:11 | A <=2-line comment is justified for unnameable why, invariant/workaround/bug-ref, anti-pattern guard | PARTIAL | rules/core.md | Core allows "non-obvious why"; the three concrete justified cases lost |
| FE-219 | cs:12 | Comment every non-obvious side-effect, explaining why | MISSING | - | Positive duty not carried; core only limits comments |
| FE-220 | cs:13 | Design rationale states the constraint, never alternatives considered | MISSING | - | No guidance on layout/visual comments; reviewers catch 5-line leo-design essays |
| FE-221 | cs:13 | No references to the mock/artifact a component was ported from in comments | MISSING | - | Same bullet; not carried |
| FE-222 | cs:13 | No walkthrough of JSX anatomy in comments | MISSING | - | Same bullet; not carried |
| FE-223 | cs:17 | Enum types come from the const array, never z.infer | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-224 | cs:17 | Inline z.enum([...]) -> extract const as const first | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-225 | cs:17 | z.infer stays for z.object/discriminatedUnion/.extract/form schemas | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-226 | cs:18 | Inline single-use z.enum schemas; named schema only at 2+ sites | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-227 | cs:19 | Shared list lives once in shared constants package beside isXType guard | PORTED | typescript-core/SKILL.md §Constants and types; prereq shared-constants-guards |  |
| FE-228 | cs:19 | Consumers call the guard instead of re-writing .some/.find narrowing | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-229 | cs:20 | No `as` casts (incl. as unknown as, as never, <T>x) without asking | PORTED+ENFORCED | rules/core.md; biome-plugins/no-as-cast.grit; scripts/check-ts-core.sh |  |
| FE-230 | cs:20 | Prefer safeParse at boundaries, discriminated unions, fix upstream type | PORTED | rules/core.md |  |
| FE-231 | cs:20 | If a cast is approved, leave a one-line comment naming the runtime invariant | MISSING | - | Approved-cast comment duty absent; grit bans every cast, so approved casts need a suppression convention |
| FE-232 | cs:21 | New value constants camelCase, derived types PascalCase singular, helpers camelCase | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-233 | cs:21 | Don't rename pre-existing constants of other styles | MISSING | - | Surgical-change limit not in plugin (may live in user-global CLAUDE.md) |
| FE-234 | cs:22 | ALL_CAPS is for numbers, never lists/taxonomies | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-235 | cs:23 | Numeric constants and all-numeric objects are SCREAMING_SNAKE_CASE | PORTED | typescript-core/SKILL.md §Constants and types |  |
| FE-236 | cs:23 | String/boolean scalars follow camelCase unless file already uses ALL_CAPS | MISSING | - | Carve-out boundary not stated |
| FE-237 | cs:27 | Money: integer cents or Decimal.js, never float math | PORTED | rules/core.md; prereq money-primitive |  |
| FE-238 | cs:28 | Annotate monetary schema fields .describe("in eur") | PORTED | typescript-core/SKILL.md §Money |  |
| FE-239 | cs:29 | Multi-currency field = two sibling keys xxx + xxx_in_display_currency, no wrapper | PORTED | typescript-core/SKILL.md §Money |  |
| FE-240 | cs:29 | moneySchema/{original,display} retired except aggregate figures | DROPPED-PLANNIX | - | Plannix legacy schema name |
| FE-241 | cs:29 | FE-picked display currency goes in cache key; producer-owned does not | PORTED | typescript-core/SKILL.md §Money |  |
| FE-242 | cs:30 | Pair only for customer-typed fields; aggregates carry display key only | PORTED | typescript-core/SKILL.md §Money |  |
| FE-243 | cs:34 | x == null, not !x, when 0 or "" are valid | PORTED | rules/core.md; typescript-core/SKILL.md §Nullish | No mechanical enforcement |
| FE-244 | cs:35 | Never assign undefined; omit key via conditional spread | PORTED+ENFORCED | rules/core.md; biome-plugins/no-undefined-assignment.grit; scripts/check-ts-core.sh |  |
| FE-245 | cs:36 | Nullable read -> form defaultValues mapper: absent stays absent (RHF untouched) | PARTIAL | RC/forms-and-validation.md §State and mapping | Maps null->undefined but not "omit the key via conditional spread" in the hydrate mapper |
| FE-246 | cs:37 | Applies to command payloads, projections, test fixtures | PORTED | biome-plugins/no-undefined-assignment.grit (any object literal) |  |
| FE-247 | cs:37 | Exception: interface requiring key present-and-undefined, with named reason comment | MISSING | - | Exception absent; grit would flag it with no escape documented |
| FE-248 | cs:41 | Abstract only with 3+ production consumers (tests don't count) | PORTED | rules/core.md; typescript-core/SKILL.md §Refactoring |  |
| FE-249 | cs:42 | A helper must hide a decision, not just forward arguments | PORTED | rules/core.md; typescript-core/SKILL.md §Refactoring |  |
| FE-250 | cs:42 | Tell: name hides construction/throws; repo already spells it out the same way elsewhere | MISSING | - | Only the signature-length tell kept; "defeats grep / makes one file the outlier" lost |
| FE-251 | cs:42 | Composition-root construction stays spelled out at each Lambda entry | PARTIAL | prereq biome-no-registry-outside-wiring; aws-lambda-hono-sst/references/lambda-handlers.md | Grit prereq bans registry outside wiring; the "don't wrap in registryFor()" rationale is not in a skill |
| FE-252 | cs:43 | Don't thread fields when a container object already carries them | PORTED | typescript-core/SKILL.md §Refactoring |  |
| FE-253 | cs:43 | Confirm with user before changes touching more files than request implies | MISSING | - | Lives only in user-global ~/.claude/CLAUDE.md; plugin installs lack it |
| FE-254 | cs:47 | Never single-letter names, not even in callbacks; reduce accumulator is acc | PORTED+ENFORCED | rules/core.md; biome-plugins/no-single-letter-identifier.grit; scripts/check-ts-core.sh |  |
| FE-255 | cs:48 | Never name constant/API field/glossary/locale key after the UI that renders it | PARTIAL | rules/core.md ("Name data for what it is") | Core lists card/tile/badge/modal; the full banned-noun list, locale-key and wire-field scope, and "renaming a shipped wire field is a migration" lost |
| FE-256 | cs:49 | Modules, subdomain folders, repos plural; contained entities singular | PORTED | ddd-fcis/SKILL.md |  |
| FE-257 | cs:50 | Module follows its aggregate name pluralised; mismatch means one is misnamed | MISSING | - | Only the plural rule kept; "fix the name before the PR" aggregate-to-module derivation absent |
| FE-258 | cs:54 | Group/tally with reduce into a Map accumulator | PORTED | typescript-core/SKILL.md §Collections |  |
| FE-259 | tg:11 | CT co-located *.ct.test.tsx via composeStories, Vitest browser mode | PORTED | storybook-and-i18n/SKILL.md §Storybook; testing/SKILL.md §Layers | Run commands dropped (repo-specific) |
| FE-260 | tg:12 | Two vitest configs: browser-mode includes only *.ct.test.tsx, Node excludes them | PORTED | testing/SKILL.md §Suite hygiene; prereq vitest-node-browser-split |  |
| FE-261 | tg:12 | Browser-mode config needs real CSS pipeline (tailwind plugin) | PORTED | testing/SKILL.md §Suite hygiene |  |
| FE-262 | tg:13 | internal-web e2e runs as a project of apps/web playwright config | DROPPED-PLANNIX | - | Plannix monorepo wiring |
| FE-263 | tg:14 | Shared fixtures (mockApi, setupActiveUserPage) beside every suite | PORTED | testing/references/layers-and-e2e.md §Suite tiers; prereq playwright-mock-api |  |
| FE-264 | tg:15 | Shared page objects consumed by all suites; grep all before deleting as orphan | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-265 | tg:15 | Selectors and multi-step actions live in page objects, not specs | PORTED | testing/SKILL.md §Layers |  |
| FE-266 | tg:16 | UI Playwright suite mocks everything external (API, auth, analytics, flags) | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-267 | tg:17 | Analytics suite: real analytics provider, APIs still mocked | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-268 | tg:19 | Live suite: real backend on personal stage, nothing mocked, thin, serial, no retries | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-269 | tg:19 | Live suite keeps response-schema validation on (E2E flag unset) | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-270 | tg:19 | Live suite own globalSetup signs in once, reuses storageState | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-271 | tg:21 | Live spec asserts invariants never seeded values | PORTED | testing/SKILL.md §Layers; layers-and-e2e.md |  |
| FE-272 | tg:21 | Live write spec cleans up in finally; never target staging/prod | PORTED | testing/SKILL.md §Layers |  |
| FE-273 | tg:25 | Don't vi.mock own modules (isolate:false shared registry) | PORTED+ENFORCED | testing/SKILL.md §Mocks and seams; prereq biome-no-mock-own-modules | Grit rule is ASK-mode prereq, not in default pack |
| FE-274 | tg:25 | Exempt-file list in biome.json only shrinks | DROPPED-PLANNIX | - | Plannix lint config |
| FE-275 | tg:27 | CT shares browser context; *.ct.isolated.test.tsx escape hatch is costly | PORTED | testing/SKILL.md §Suite hygiene |  |
| FE-276 | tg:27 | Keep optimizeDeps force:true on every browser project | PORTED | testing/SKILL.md §Suite hygiene |  |
| FE-277 | tg:29 | Reach browser API through a seam; test logic in Node with in-memory store | PORTED | testing/SKILL.md §Mocks and seams |  |
| FE-278 | tg:31 | Leak check: maxWorkers=1 + shuffle files over ~20 seeds | PORTED | testing/SKILL.md §Suite hygiene |  |
| FE-279 | tg:33 | Don't test a library; assert our code around it | PORTED | testing/SKILL.md §Assertions |  |
| FE-280 | tg:35 | e2e/ui spec must not touch real providers/backend; move to own suite | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-281 | tg:36 | Frontend "integration tests" means the UI Playwright suite, never Vitest | PORTED | testing/references/layers-and-e2e.md §Layer gate |  |
| FE-282 | tg:36 | Component coverage in ct.test, not play fns; no "it renders" smoke tests | PORTED | testing/SKILL.md §Layers |  |
| FE-283 | tg:37 | No runtime USE_MOCK_DATA toggle to make a hook testable | PORTED | testing/SKILL.md §Mocks and seams |  |
| FE-284 | tg:38 | Non-default test timeouts carry one-line WHY comment | PORTED | testing/SKILL.md §Assertions |  |
| FE-285 | tg:39 | No silent-pass guards (isVisible().catch(()=>false)) | PORTED+ENFORCED | testing/SKILL.md §Assertions; scripts/check-ts-core.sh | Hook only matches isVisible/isChecked/isEnabled + .catch(()=> |
| FE-286 | tg:40 | Exception: motion.div + IntersectionObserver reveal in CT asserts DOM presence | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-287 | tg:41 | "Which layer?" gate: decide by what is rendered, not asserted | PORTED | testing/SKILL.md §Layers; layers-and-e2e.md §Layer gate |  |
| FE-288 | tg:41 | Routed page/step/section tested in e2e/ui; CT keeps validation gates + CT-only states | PORTED | testing/references/layers-and-e2e.md §Layer gate |  |
| FE-289 | tg:41 | Below page level stays CT; a Playwright assertion on it is a smell | PORTED | testing/references/layers-and-e2e.md §Layer gate |  |
| FE-290 | tg:41 | CT accessible-name queries immune to DOM-shape drift | PORTED | testing/references/layers-and-e2e.md §Layer gate |  |
| FE-291 | tg:41 | A user goal belongs in e2e/ui at any level; overlay CT stops at enabled submit | PORTED | testing/SKILL.md §Layers |  |
| FE-292 | tg:42 | UI specs organized by user goal: folder=area, file=verb+object, never mechanism/ticket | PORTED | testing/SKILL.md §Layers |  |
| FE-293 | tg:42 | Top-level describe=goal, nested=scenarios, edge cases in sibling describe | PORTED | testing/references/layers-and-e2e.md §Spec organization |  |
| FE-294 | tg:42 | Access/redirect guards live in goal they guard; autosave payloads in section goal file | PORTED | testing/references/layers-and-e2e.md §Spec organization |  |
| FE-295 | tg:43 | Stateful mocks share MSW state via pure *.state.ts, never copy | PORTED | testing/SKILL.md §Mocks and seams |  |
| FE-296 | tg:43 | Use mockApi delayMs for in-flight states | PORTED | testing/references/layers-and-e2e.md §Spec organization |  |
| FE-297 | tg:44 | e2e/ is type-checked in Tier 1; fixtures typed against real output types | PORTED | testing/SKILL.md §Layers |  |
| FE-298 | tg:45 | Form-thoroughness tests are a sibling top-level describe with own beforeEach | PORTED | testing/references/layers-and-e2e.md §Spec organization |  |
| FE-299 | tg:49 | Never test the handler file or "extracted for testability" helpers in it | PORTED | testing/SKILL.md §Don't test wiring; aws-lambda-hono-sst/references/testing-wiring.md |  |
| FE-300 | tg:49 | If asked to test a handler-shaped file, push back, ask which domain function | PORTED | testing/SKILL.md §Don't test wiring |  |
| FE-301 | tg:53 | Non-label-associated money inputs: locate by id, assert data-numeric-value | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-302 | tg:54 | Switch accessible name from one label only | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-303 | tg:55 | Symmetric add/edit sheets: add CTA needs exact:true | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-304 | tg:56 | Contained tiles: act on role=checkbox, not hidden input | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-305 | tg:56 | Hidden radio checked state: query [role=radio], assert data-state | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-306 | tg:57 | Sheet titles render only when isLarge or onBack passed; assert dialog + field | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-307 | tg:58 | Changing callout copy: grep both glossary key and literal across CT | PORTED | testing/references/layers-and-e2e.md §Locator gotchas |  |
| FE-308 | tg:58 | Educational callouts are <Alert feedback="info"> (no type="info") | DROPPED-PLANNIX | - | fe-common Alert API |
| FE-309 | tg:62 | Spec needing external provider: move folder, add config, add script, document split | PORTED | testing/references/layers-and-e2e.md §Suite tiers | Doc path dropped |
| FE-310 | tg:69 | Suite-specific fixtures sit beside their specs; no cross-folder reach-in | PORTED | testing/references/layers-and-e2e.md §Suite tiers |  |
| FE-311 | ta:9 | Assert on results, not interactions | PORTED | testing/SKILL.md §Assertions |  |
| FE-312 | ta:10 | toHaveBeenCalledWith only for third-party wire contract or absence-of-call guard | PORTED | testing/SKILL.md §Assertions | Plugin adds a component-callback-contract allowance (broader than source) |
| FE-313 | ta:18 | Never spy on observability, not even .not.toHaveBeenCalled(); use RecordingLogger.entries | PORTED+ENFORCED | testing/SKILL.md §Assertions; prereq biome-no-observability-assertions | Grit rule is auto prereq, not in default pack |
| FE-314 | ta:23 | Judge per-assertion, not per-file | PORTED | testing/SKILL.md §Assertions |  |
| FE-315 | ta:28 | Don't unit-test files importing DependencyRegistry; extract to .ch/.qh with params | PORTED | testing/SKILL.md §Don't test wiring; aws-lambda-hono-sst/references/testing-wiring.md |  |
| FE-316 | ta:35 | Don't test a library; extract own logic to pure function | PORTED | testing/SKILL.md §Assertions |  |
| FE-317 | ta:43 | as unknown as mocks and vi.mock of own modules fail lint | PORTED+ENFORCED | testing/SKILL.md §Mocks and seams; biome-plugins/no-as-cast.grit; prereq biome-no-mock-own-modules |  |
| FE-318 | ta:46 | Use a filtering fake repository instead of a mock only observed for calls | PORTED | testing/SKILL.md §Mocks and seams |  |
| FE-319 | ta:47 | Grit plugin severity (warn->error) set in register_diagnostic, not biome.json | MISSING | - | Plugin-maintenance fact not documented in README/bootstrap |
| FE-320 | ta:50 | Repo test hands makeDb a fakeDocumentClient, not vi.mock of AWS SDK | PORTED | testing/SKILL.md §Mocks and seams; prereq fake-document-client |  |
| FE-321 | ta:53 | Leak check on ONE worker over ~20 seeds | PORTED | testing/SKILL.md §Suite hygiene |  |
| FE-322 | ta:57 | Don't swap SDK via vitest alias or test-stubs; inject as a port | PORTED | testing/SKILL.md §Mocks and seams |  |
| FE-323 | ta:61 | Only one adapter imports a vendor SDK (grit-enforced) | PORTED+ENFORCED | testing/SKILL.md §Mocks and seams; prereq biome-no-vendor-sdk-import | Grit rule is ASK prereq |
| FE-324 | ta:64 | New shared vitest config must be in turbo globalDependencies | PORTED | testing/SKILL.md §Suite hygiene |  |
| FE-325 | ux:14 | One symmetric sheet per entity handles add AND edit | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-326 | ux:18 | data?: Entity discriminates add/edit; key remount per target | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-327 | ux:18 | Edit save gated on !isDirty only, never !isValid | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-328 | ux:21 | Add mode offers "save and add another": reset, focus first field | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-329 | ux:23 | Multi-step sheet uses onBack; header renders at every viewport | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-330 | ux:28 | Immutable-after-create fields render as FakeInput, not disabled | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-331 | ux:30 | List stays AddOnDemandList with onAddRequest; don't hand-roll affordances | DROPPED-PLANNIX | - | Plannix component; generic reuse rule exists |
| FE-332 | ux:32 | Section owns one SheetState union; never inside list primitive | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-333 | ux:34 | Submit wiring follows persistence (native form id vs type=button) | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-334 | ux:34 | Field-array edits via Controller rows + setValue, not fields.update() | PORTED | ux-principles/SKILL.md §Entity lists |  |
| FE-335 | ux:43 | Optional lists use declared-empty checkbox, not bare checkboxes/radios | PORTED | ux-principles/SKILL.md §Empty states |  |
| FE-336 | ux:45 | Required lists gate Continue and explain why | PORTED | ux-principles/SKILL.md §Empty states |  |
| FE-337 | ux:51 | Entity remove actions carry destructive tone | PORTED | ux-principles/SKILL.md §Destructive actions |  |
| FE-338 | ux:52 | Deleting user-entered financial item needs recovery path (confirm or undo) | PORTED | ux-principles/SKILL.md §Destructive actions |  |
| FE-339 | ux:55 | Confirm skippable only for local drafts, exception written down | PORTED | ux-principles/SKILL.md §Destructive actions |  |
| FE-340 | ux:64 | Field-specific info callout sits below the field it explains | PORTED | ux-principles/SKILL.md §Educational callouts |  |
| FE-341 | ux:70 | Required fields render before optional ones | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-342 | ux:72 | Pass required to every semantically-required field | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-343 | ux:75 | Field description fits one line (~70 chars) | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-344 | ux:78 | Every editable field carries a description for even rhythm | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-345 | ux:82 | Text tied to a field is its description, never loose Typography | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-346 | ux:85 | Live-computed value sits beside field as read-only FakeInput, two columns | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-347 | ux:89 | Stacked footer buttons by emphasis, tertiary on top, all fullWidth | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-348 | ux:92 | Read-only earlier-step context above a Separator, no description | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-349 | ux:96 | Errors surface on submit; scroll to and focus first invalid field | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-350 | ux:98 | Submit buttons never gated on validity (!isValid) | PORTED+ENFORCED | ux-principles/SKILL.md §Forms and validation; scripts/check-ts-core.sh | Hook regex catches disabled={...!isValid} only, not aliases like isSubmittable |
| FE-351 | ux:101 | onClick advance button validates first: if (await form.trigger()) onNext() | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-352 | ux:104 | Array-level refine with no renderer needs visible Alert reading .message ?? .root?.message | PORTED | ux-principles/SKILL.md §Forms and validation |  |
| FE-353 | ux:108 | Optimistic mutations follow four-step pattern; no progress ticks before server confirms | PORTED | ux-principles/SKILL.md §Forms and validation; react-query-and-forms |  |
| FE-354 | ux:111 | Submit failure always visible to user; no silent re-enable | PORTED | react-query-and-forms/SKILL.md §Mutation toasts |  |
| FE-355 | ux:115 | Scroll-spy click stays active until next manual gesture (wheel/touchmove/keydown) | PORTED | ux-principles/references/scroll-spy.md |  |
| FE-356 | ux:115 | Never release scroll-spy lock on scrollend or setTimeout | PORTED | ux-principles/references/scroll-spy.md |  |
| FE-357 | ux:115 | Gesture listeners added in same effect as the observer, cleaned together | PORTED | ux-principles/references/scroll-spy.md |  |
| FE-358 | ux:127 | Active item = global max intersection ratio across all sections via ref map | PORTED | ux-principles/references/scroll-spy.md |  |
| FE-359 | ux:131 | Retain last-active section when nothing intersects | PORTED | ux-principles/references/scroll-spy.md |  |
| FE-360 | ux:133 | Scroll-spy geometry not drivable in CT; cover click contract, verify manually | PORTED | ux-principles/references/scroll-spy.md |  |
| FE-361 | ux:139 | Consistency test: diff new surface interactions against reference; divergence needs written exception | PORTED | ux-principles/SKILL.md §Consistency test |  |
| FE-362 | ux:11 | Reference implementation is liability-overlay-container | DROPPED-PLANNIX | - | Names Plannix files |
| FE-363 | nx:12 | pages/*.tsx is the routing layer; owns routing, query params, auth | PORTED | nextjs/SKILL.md |  |
| FE-364 | nx:12 | Framework-coupled hooks (useRouter, useSearchParams, URL-derived) live in pages only | PORTED | nextjs/SKILL.md |  |
| FE-365 | nx:15 | Module exposes onBack; page wires it to router.back()/push | PORTED | nextjs/SKILL.md |  |
| FE-366 | nx:17 | Nav/list links use next/link with aria-current="page" | PORTED | nextjs/SKILL.md |  |
| FE-367 | nx:17 | Other-router app uses its own Link wrapper | PORTED | nextjs/SKILL.md |  |
| FE-368 | tr:11-16 | tracking.md: Mixpanel useTracking hook, event schemas, non-prod project check | DROPPED-PLANNIX | - | Nothing portable beyond "inject a port", already in logger rule |
| FE-369 | em:8-15 | email-templates.md: absolute image URLs, no SVG/WebP, Font component, legal footer | DROPPED-PLANNIX | - | Email-client facts portable but not preferences; legal/brand Plannix-only |
| FE-370 | sb:10-49 | sandbox.md: two tiers, prototype glossary holds literal copy, no locale keys | DROPPED-PLANNIX | - | Sandbox paths; "waives ceremony only, codestyle applies" is portable idea but Plannix-only workflow |
| FE-371 | si:3-13 | skill-installation.md: weigh context cost; prefer on-demand over always-loaded | DROPPED-PLANNIX | - | Embodied by plugin leo-design (1KB core + on-demand skills, README); no rule text |

## 1. Counts per status (371 rows)

| status | count |
|---|---|
| PORTED | 297 |
| PORTED+ENFORCED | 14 |
| PARTIAL | 7 |
| MISSING | 19 |
| DROPPED-PLANNIX | 34 |

Combined PORTED (incl. +ENFORCED) = 311. Of the 14 PORTED+ENFORCED rows, 9 are enforced by a default hook or Pack grit rule (cs:8, cs:10, cs:20, cs:35, cs:47, fg:222, fg:253, tg:39, ux:98) and 5 only by an on-demand Prereq grit (fg:188, tg:25, ta:18, ta:43, ta:61).

## 2. MISSING and PARTIAL rows ranked by importance

H = a reviewer would catch violations in PRs; M = plausible catch; L = trivia. The plugin carries nearly every portable rule; the loss concentrates in comment discipline and naming scope.

### High

| id | source | status | rule | what is lost |
|---|---|---|---|---|
| FE-215 | cs:9 | PARTIAL | Delete process-narration on sight (diff-narration, restatement, work-marking, scaffolding, hedging) | Five named categories and "on sight, incl. nearby code" lost; only diff narration kept |
| FE-220 | cs:13 | MISSING | Design rationale states the constraint, never alternatives considered | No guidance on layout/visual comments; reviewers catch 5-line leo-design essays |
| FE-255 | cs:48 | PARTIAL | Never name constant/API field/glossary/locale key after the UI that renders it | Core lists card/tile/badge/modal; the full banned-noun list, locale-key and wire-field scope, and "renaming a shipped wire field is a migration" lost |

### Medium

| id | source | status | rule | what is lost |
|---|---|---|---|---|
| FE-190 | fg:248 | MISSING | No `void` operator rule (cross-referenced to codestyle) | Referenced but not present in codestyle-guidelines.md (dangling); content unknown |
| FE-191 | fg:248 | MISSING | "Extract-and-grep" rule (cross-referenced to codestyle) | Referenced but not present in codestyle-guidelines.md (dangling); content unknown |
| FE-219 | cs:12 | MISSING | Comment every non-obvious side-effect, explaining why | Positive duty not carried; core only limits comments |
| FE-231 | cs:20 | MISSING | If a cast is approved, leave a one-line comment naming the runtime invariant | Approved-cast comment duty absent; grit bans every cast, so approved casts need a suppression convention |
| FE-245 | cs:36 | PARTIAL | Nullable read -> form defaultValues mapper: absent stays absent (RHF untouched) | Maps null->undefined but not "omit the key via conditional spread" in the hydrate mapper |
| FE-257 | cs:50 | MISSING | Module follows its aggregate name pluralised; mismatch means one is misnamed | Only the plural rule kept; "fix the name before the PR" aggregate-to-module derivation absent |

### Low

| id | source | status | rule | what is lost |
|---|---|---|---|---|
| FE-002 | fg:16 | PARTIAL | "Decided, rolling out" rows ship only in a whole-app PR naming decision ID | Off-limits-until-shipped kept; the whole-app-PR / decision-ID (Migration Rule) mechanism lost |
| FE-004 | fg:16 | MISSING | New leo-design decision lands in DESIGN.md in same PR as tokens/components | Portable "leo-design doc updated with the tokens PR" rule not carried; no stated reason |
| FE-010 | fg:24 | PARTIAL | Typed *.glossary.ts keys; never inline t("glossary:...") strings | Typed glossary const kept; "never inline the namespaced key string at call sites" lost |
| FE-043 | fg:51 | MISSING | Component's own outline: prefer component variant (Card border_size) over raw class | Portable "variant before raw class for own perimeter"; implied by variants rule but not stated |
| FE-055 | fg:62 | MISSING | Tables built on @tanstack/react-table with createColumnHelper | Library choice is portable but not stated; may be intentional Plannix-only |
| FE-213 | cs:8 | MISSING | One-line history allowed only when it is the reason for a live constraint | Narrow carve-out absent; core says "never history" |
| FE-214 | cs:8 | MISSING | Delete history comments you find while editing nearby | Clean-as-you-go duty not carried |
| FE-218 | cs:11 | PARTIAL | A <=2-line comment is justified for unnameable why, invariant/workaround/bug-ref, anti-pattern guard | Core allows "non-obvious why"; the three concrete justified cases lost |
| FE-221 | cs:13 | MISSING | No references to the mock/artifact a component was ported from in comments | Same bullet; not carried |
| FE-222 | cs:13 | MISSING | No walkthrough of JSX anatomy in comments | Same bullet; not carried |
| FE-233 | cs:21 | MISSING | Don't rename pre-existing constants of other styles | Surgical-change limit not in plugin (may live in user-global CLAUDE.md) |
| FE-236 | cs:23 | MISSING | String/boolean scalars follow camelCase unless file already uses ALL_CAPS | Carve-out boundary not stated |
| FE-247 | cs:37 | MISSING | Exception: interface requiring key present-and-undefined, with named reason comment | Exception absent; grit would flag it with no escape documented |
| FE-250 | cs:42 | MISSING | Tell: name hides construction/throws; repo already spells it out the same way elsewhere | Only the signature-length tell kept; "defeats grep / makes one file the outlier" lost |
| FE-251 | cs:42 | PARTIAL | Composition-root construction stays spelled out at each Lambda entry | Grit prereq bans registry outside wiring; the "don't wrap in registryFor()" rationale is not in a skill |
| FE-253 | cs:43 | MISSING | Confirm with user before changes touching more files than request implies | Lives only in user-global ~/.claude/CLAUDE.md; plugin installs lack it |
| FE-319 | ta:47 | MISSING | Grit plugin severity (warn->error) set in register_diagnostic, not biome.json | Plugin-maintenance fact not documented in README/bootstrap |

## 3. MECHANICAL-NOT-ENFORCED

Rules checkable by grep or Biome that no default hook or Grit rule implements. "regex" targets scripts/check-ts-core.sh; "grit" targets a new biome-plugins/*.grit.

| source rule | idea |
|---|---|
| fg:252 no useCallback/useMemo without justification | regex `\buse(Callback\|Memo)\(` in .tsx; hook warns unless previous line has a `//` comment |
| fg:60 no raw input/select/label | grit: JSX element name in `input\|select\|textarea\|label` lower-case intrinsic in app code |
| fg:62 no raw table markup | grit: JSX intrinsic `table\|thead\|tbody\|tr\|td` outside the shared Table primitive |
| fg:63 no setTimeout+useRef debounce | regex `setTimeout\(` in .tsx/hook files, advisory |
| fg:21 no className on shared components | grit: JsxAttribute `className` on a capitalized element imported from the shared package (needs import list override) |
| fg:71 no router hooks in modules | grit: import of `useRouter\|useSearchParams\|useNavigate` from `next/*` or router package, scoped by overrides to the modules folder |
| fg:218 raw Tailwind spacing | regex `\b(gap\|p\|px\|py\|pt\|pb\|m\|mx\|my\|space-[xy])-[0-9]+\b` inside className strings |
| fg:219 arbitrary sizing | regex `\b(max-w\|w\|h\|min-w)-\[[0-9]+px\]` |
| fg:266 default gray hexes | regex `#[0-9A-Fa-f]{6}\b` in .tsx/.css outside the token file |
| fg:274 literal motion durations | regex `\bduration-[0-9]{2,4}\b\|duration:\s*0?\.[0-9]+` |
| fg:137 USE_MOCK_DATA toggle | regex `USE_MOCK_DATA` anywhere |
| fg:146 .parse() in command files | regex `\.parse\(` in files named `submit-*.ts(x)` |
| fg:147 inline query keys | regex `queryKey:\s*\[` in files not named `*.qk.*` |
| fg:74 form.trigger() after reset | multiline regex `reset\([^)]*\)[\s\S]{0,80}\.trigger\(` |
| fg:254 enabled gated on isValid alone | regex `enabled:\s*isValid\s*[,}]` |
| fg:75 nullable in form schema | regex `\.nullable\(\)` in files named `use-*-form.ts` |
| zod read schemas never optional (zod-schemas) | regex `\.optional\(\)` in `get-*.ts(x)` query files |
| fg:241 title: in story meta | regex `^\s*title:` in *.stories.tsx |
| fg:240 play must not assert | regex `expect\(` inside a `play:` body in *.stories.tsx |
| fg:236 every page/container has a story | file-existence check: `*.page.tsx` or `*-container.tsx` without sibling `*.stories.tsx` |
| tg:36 no render-only smoke tests | regex `it\(["']renders` in *.ct.test.tsx |
| tg:38 timeout without WHY | regex `timeout:\s*[0-9]+` where the previous line is not a `//` comment |
| tg:42 spec file named for mechanism/ticket | filename regex `(matrix\|hydration\|layout\|routing)\.spec\|DEV-[0-9]+` |
| ta:9 interaction assertions | grit warn: `expect($x).toHaveBeenCalledWith($...)` (severity warn, reviewer judges the two exceptions) |
| tg:39 silent-pass guard breadth | widen regex to any locator method followed by `.catch\(\s*\(\)\s*=>\s*(false\|true\|undefined)` |
| cs:10 block/JSDoc comments over 2 lines | awk: `/*` to `*/` spanning 4+ lines (3+ lines of body) |
| cs:8 history tags | regex in comments: `\b(C[0-9]+\|phase [0-9]+\|scheduled for (deletion\|removal)\|temporary)\b` |
| cs:9 section scaffolding | regex `//\s*-{3,}\|//\s*(new\|updated\|added\|changed)\b` |
| cs:20 approved cast without invariant comment | grit: `as` (non-const) where the previous line is not a `//` comment, replaces the blanket ban |
| cs:17/18 enum via z.infer, named single-use z.enum | regex `export const \w+Schema = z\.enum\(` and `z\.infer<typeof \w+(Enum\|Type)Schema>` |
| cs:22/23 constant naming | regex `export const [A-Z][A-Z0-9_]+ = \[` (ALL_CAPS list) and `export const [a-z]\w* = [0-9.]+;` (camelCase numeric) |
| cs:29 original/display wrapper | grit: object literal with keys `original` and `display` |
| cs:48 UI nouns in data names | regex on object keys in `*glossary*`, `*.schema.ts`, constants: `\b\w*(card\|tile\|badge\|modal\|sheet\|tooltip\|banner\|chip\|row\|column)\w*\s*:` |
| fg:22/ux icons ad hoc | regex `import .* from ["'].*\.svg` in .tsx |
| fg:28 Link with onClick and no href | regex `<Link(?![^>]*href)[^>]*onClick` |
| fg:27 onClick navigate | regex `onClick=\{\(\)\s*=>\s*(router\.)?(push\|navigate)\(` |
| fg:183 module-level mutable state | regex `^let ` (column 0) in .ts/.tsx; plus `useSyncExternalStore` |
| ux:34 fields.update() | regex `\bfields\.update\(` |
| fg:188 Sentry.capture in app code | regex `Sentry\.capture` outside the adapter; or install prereq biome-no-vendor-sdk-import by default |
| tg:25 vi.mock of own modules | ship prereq biome-no-mock-own-modules in the default Pack (currently ASK) |
| ta:18 observability assertions | ship prereq biome-no-observability-assertions in the default Pack (currently auto prereq only) |
