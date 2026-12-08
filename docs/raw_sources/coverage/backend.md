# Reverse coverage audit: Plannix backend rules -> leo-coding-preferences plugin

Sources: `plannix/.claude/rules/` `backend-guidelines.md` (BG), `prototype-backend-guidelines.md` (PB), `sandbox-server-guidelines.md` (SB), `schema-guidelines.md` (SC).

Plugin location shorthand (all under `/Users/leobo/Desktop/Repos/leo-coding-preferences/`):
`mod`=skills/ddd-fcis/references/module-layout.md, `agg`=.../aggregates-entities-serializers.md, `repo`=.../repositories.md, `cqrs`=.../cqrs-and-fcis.md, `di`=.../di-and-module-interfaces.md, `ddd`=skills/ddd-fcis/SKILL.md, `lam`=skills/aws-lambda-hono-sst/references/lambda-handlers.md, `ddb`=.../dynamodb.md, `hono`=.../hono-routes.md, `sst`=.../sst-stacks-and-env.md, `wir`=.../testing-wiring.md, `aws`=skills/aws-lambda-hono-sst/SKILL.md, `zod`=skills/zod-schemas/SKILL.md, `tsc`=skills/typescript-core/SKILL.md, `test`=skills/testing/SKILL.md, `core`=rules/core.md, `hook`=scripts/check-ts-core.sh (PostToolUse, automatic), `grit:<name>`=biome-plugins/<name>.grit (shipped; active only once installed in the target repo's biome.json), `prq:<id>`=plugins/leo-guardians/prereqs/templates/<id> (installed by prereqs.py when missing).

Enforcement caveat: ENFORCED here means a hook, Grit rule or guard-test template exists in the plugin. Grit rules and guard tests only bite after the prereqs flow installs them into the target repo; the hook runs automatically on every Write/Edit of a .ts file.

| id | source | rule | status | plugin location | note |
|---|---|---|---|---|---|
| BE-001 | BG:20 | Wrap handlers in shared observability wrapper; wrapper owns env/auth/validation/response | PORTED | aws Lambda handlers; lam Shape; prq:lambda-handler-wrapper | Vendor/class names generalised |
| BE-002 | BG:21 | No try/catch around repo calls; optional read via find() | PORTED | aws; lam Errors | - |
| BE-003 | BG:22 | Static error messages, data in context object | PORTED+ENFORCED | lam Errors; grit:no-dynamic-error-message; prq:internal-error | - |
| BE-004 | BG:23 | Log prefixes with emoji (saved/searching/failed) | MISSING | - | Style convention, portable, absent with no stated reason |
| BE-005 | BG:24 | Skip-and-warn via injected Logger, not console.warn | PORTED+ENFORCED | lam Logging; hook (console.warn); grit:no-console-log-warn | - |
| BE-006 | BG:25 | Never call Sentry capture/setUser in domain/route code; take Logger dep (registry, deps field, param, entry-point adapter) | PORTED+ENFORCED | lam Logging; prq:biome-no-vendor-sdk-import; prq:vendor-logger-adapter | Token names (client_logger) dropped |
| BE-007 | BG:25 | Tests assert on RecordingLogger.entries; observability spies banned | PORTED+ENFORCED | test Assertions; prq:biome-no-observability-assertions; prq:logger-port | - |
| BE-008 | BG:26 | Only two files import the error-reporting SDK (adapter + runtime init), lint-enforced | PORTED+ENFORCED | lam Logging; prq:biome-no-vendor-sdk-import | - |
| BE-009 | BG:26 | Add Sentry tags via wrapper's second arg, not SDK scope | PORTED | lam Shape | Optional `logger` arg of the wrapper not mentioned (Plannix API detail) |
| BE-010 | BG:27 | `level` = should a human look; legit outcome is info, not warning | PORTED | lam Logging Level | - |
| BE-011 | BG:28 | No console.log narrating a loop body; one log for the decision | PORTED+ENFORCED | lam Logging; grit:no-console-log-warn | Grit bans all console.log, not only loop ones |
| BE-012 | BG:29 | One aggregate logger.log per loop after it, never one per failure | PORTED | lam Logging (code sample); aws | - |
| BE-013 | BG:29 | A per-item helper must not aggregate; caller owning the loop reports | PORTED | lam Logging | - |
| BE-014 | BG:30 | Only exemption: loop over fixed source-declared array | PORTED | lam Logging; aws | - |
| BE-015 | BG:30 | Small-in-practice or MAX_X_PER_RUN loops still aggregate; applies to info success logs | PORTED | lam Logging | - |
| BE-016 | BG:34 | Reads = *.qh.ts under core/queries/<name>/; mutations via command bus POST | PORTED | mod tree; hono Reads vs writes | - |
| BE-017 | BG:35 | Command file = kebab-case of class + .ch.ts (also in Lambda glue); never named after trigger; rename test | PORTED | mod Naming; lam Naming command files | - |
| BE-018 | BG:36 | Schemas next to handlers as {name}.request/.query/.response.schema.ts | PARTIAL | cqrs Schema naming | "next to handler" and body/response kept; the .request/.query/.response suffix triple lost |
| BE-019 | BG:37 | Never re-export an imported symbol, except module index.ts | PORTED | ddd; mod Public surface; lam Placement | - |
| BE-020 | BG:38 | Carve-out is modules/<name>/index.ts only; rest under internal/; cross-module import names bare root; guard test | PORTED+ENFORCED | mod Public surface; prq:guard-module-boundary | Guard is ASK-mode template |
| BE-021 | BG:39 | Only two exemptions: DI composition root, test fixtures | PORTED | mod Public surface | - |
| BE-022 | BG:40 | Barrel export costs load time; no module-scope side effects; import type | PORTED | mod Public surface; lam Placement | - |
| BE-023 | BG:41 | No _public/ dir, no *.dto.ts; type lives in owning internal file | PORTED | ddd; mod Public surface | Known decision |
| BE-024 | BG:42 | Lambda glue in functions/src subtree of plannix-services; infra-only handlers in infra/functions | DROPPED-PLANNIX | - | Package layout specific; generic "glue is own subtree" kept in lam Placement |
| BE-025 | BG:43 | composed-views/<context>/ owns every projection (cross-module or single-module DTO); module exposes state; cross-module .qh.ts in a module is misplaced; guard list only shrinks | PORTED+ENFORCED | di Composed views; prq:guard-cross-module-queries | - |
| BE-026 | BG:43 | FCIS layering inside a context (pure reads/, imperative qh shells, thin routes) per ADR-001 | DROPPED-PLANNIX | - | Points at Plannix ADR doc |
| BE-027 | BG:44 | Composed view registered on registry and resolved by route; no readDeps thunk in module; no inline `new XQueryHandler` in route | PORTED | di Composed views | - |
| BE-028 | BG:44 | Module exposes read primitives, never repos, for a view to use | PORTED | di Composed views | - |
| BE-029 | BG:44 | Hub entries are lazy getters, not eagerly built values | PORTED | di Composed views | - |
| BE-030 | BG:44 | Shared dep set built once as local `const xDeps = () => ...` in hub | MISSING | - | Low-value detail |
| BE-031 | BG:45 | Thunk survives only where views cannot leave or collapsing changes what is built; laziness alone never the reason | DROPPED-PLANNIX | - | rendix-specific justification |
| BE-032 | BG:46 | Both boundary guards under-report; green run is not proof; name view <name>.qh.ts; check loader imports by hand | PORTED | di Composed views | - |
| BE-033 | BG:50 | New module is generated (gen:module), never hand-written; hand-writing is a review finding | PORTED | mod Canonical tree intro | Command name dropped; "review finding" softened to "drifts" |
| BE-034 | BG:52 | New folder uses canonical tree from day one regardless of DI pattern | PORTED | mod Canonical tree | - |
| BE-035 | BG:54-71 | Canonical tree: index.ts, internal/{module, module.impl, core/{commands,queries,engine,events,constants,repos,domain,utils}, implementations, .docs} | PORTED | mod Canonical tree | .docs/ (ADRs) folder omitted |
| BE-036 | BG:68 | core/utils holds only leftovers; NO services/ ports/ loaders/ adapter/ serialization/ _shared/ under core/ | PARTIAL | mod tree (utils) | Says "what fits nowhere else"; forbidden-folder list lost |
| BE-037 | BG:66 | core/repos also holds ports/gateways core calls; implementations/ provides them | PORTED | mod tree comment | - |
| BE-038 | BG:73 | No file at domain root beside index.ts; no second dir beside internal/ | PORTED | mod Canonical tree | - |
| BE-039 | BG:75 | Placement settled by majority, not nearest neighbour; older modules not mirrored; count first | PORTED | mod Canonical tree | Concrete find command dropped (fine) |
| BE-040 | BG:77 | Repo files <name>.dynamoRepo.ts in implementations/; bare .repo.ts = interface in core/repos; guard test | PORTED+ENFORCED | repo Standard surface; mod tree; prq:guard-repository-naming | - |
| BE-041 | BG:78 | Derivations are <Name>Engine static classes in <name>.engine.ts in core/engine | PORTED | cqrs Engines; mod tree | - |
| BE-042 | BG:78 | No "...ReadModel" class names: read model is a stored projection, not a calculator | MISSING | - | Plugin agg uses "read models" as static calculator classes, the opposite vocabulary (source is itself inconsistent: PB:25 also calls them read models) |
| BE-043 | BG:79 | Engine is for math only; lookups/mappings inline; smell find/?./ternary methods | PORTED | cqrs Engines | - |
| BE-044 | BG:80 | A repo never calls an engine; no repo method answering domain question (tutorOf) | PORTED | repo Standard surface | - |
| BE-045 | BG:81 | Tests in __tests__/ (never __test__/), mirror subject name incl kind, fixtures in __fixtures__/ | PORTED+ENFORCED | mod Naming; hook (__test__ check) | Hook checks only the __test__ spelling |
| BE-046 | BG:82 | File name carries kind from fixed list; never PascalCase class-named file | PORTED | ddd Module boundary; mod Naming | List in ddd omits .sanitizer/.dynamoRepo (they appear elsewhere) |
| BE-047 | BG:82 | Never a hyphenated kind (x-schema.ts, x-read-model.ts); loader is load-<what>.ts; folders kebab-case | PARTIAL | mod Naming | Hyphenated-kind ban lost; kebab folders and load-<what> kept |
| BE-048 | BG:83 | Server-owned config in core/constants; threshold/authz inputs never arrive on the wire; request field feeding it is a defect | PORTED | mod Static data | - |
| BE-049 | BG:84 | Cross-folder imports use hono-apps/modules alias; Biome bans relative cross-folder | DROPPED-PLANNIX | - | Alias name and Biome config specific |
| BE-050 | BG:85 | Module exposes one method per command; route switches on discriminator; no <context>.ch.ts dispatcher | PORTED | cqrs Commands vs queries; ddd CQRS | - |
| BE-051 | BG:86 | Switch ends in exhaustiveness guard (`never` + throw); verify by deleting a case | PORTED+ENFORCED | cqrs; grit:no-switch-without-default | Grit only requires a `default`, does not check the `never` assignment |
| BE-052 | BG:87 | No live dispatcher exemption; generic handler gets its own method switching on provider | PARTIAL | cqrs | Prologue/epilogue-as-private-helper kept; generic-provider-method case lost |
| BE-053 | BG:87 | Shared prologue/epilogue extracted as named private helper in module impl | PORTED | cqrs | - |
| BE-054 | BG:88 | Even an exempt dispatcher stays internal; caller identity rides on module method | PARTIAL | di (identity on method) | "Class stays in internal/" not stated |
| BE-055 | BG:89 | Routes are thin glue: validate, read identity, switch, call module, return status; smell importing domain const/*.ch.ts | PORTED | di Routes are thin glue; hono | - |
| BE-056 | BG:90 | Caller identity resolved in route/glue and passed as param; no module depends on auth module; resolver callback when set unknown | PORTED | di What a factory may be handed | JWT-blank patrol fallback is Plannix-only |
| BE-057 | BG:91 | A module never runs another module's write; async side effect or route sequences; reading to validate is fine | PORTED | di What a factory may be handed | - |
| BE-058 | BG:91 | Route keeps one sequence per command, no lookups/branching beyond passing result | PORTED | di Routes are thin glue; cqrs | - |
| BE-059 | BG:92 | Seeding module is the standing process manager and may call other modules' writes | PORTED | di (designated process-manager exception) | Module name dropped |
| BE-060 | BG:93 | _shared/flows: handler classes <Name>Command.execute(userId,input), deps <Name>CommandDeps, flows/<name>/<name>.ch.ts; branching and compensation ok, HTTP not; checks in flows.validators.ts | PARTIAL | di (flow bullet) | Flow concept, compensation, no-HTTP kept; folder, class/deps naming and validators file lost |
| BE-061 | BG:94 | Per-command folder: file stem = folder, one class per folder, split method-per-command classes, _shared/ for helpers, union in <context>-commands.schema.ts | PORTED | mod Naming; ddd | "Each command takes only its own deps" not explicit |
| BE-062 | BG:95 | Moving files: git mv and verify git show --stat shows renames | PORTED | mod Canonical tree | - |
| BE-063 | BG:99 | Commands never return data; return status or void; data-returning = query with own route; named external-artifact exception | PORTED | cqrs Commands vs queries | - |
| BE-064 | BG:100 | Smell: *Command with Promise<ResultData>; convert to QueryHandler + dedicated POST taking bare input | PORTED | cqrs | - |
| BE-065 | BG:101 | A shipped wire outlives reclassification; switch calls the read | PORTED | cqrs | - |
| BE-066 | BG:102 | Every handler load -> (validate) -> logic -> save -> (publish); load/validate private; smells | PORTED | cqrs FCIS; ddd | - |
| BE-067 | BG:103 | execute input is minimal named-fields interface, never envelope or its alias; leaf types reusable; adapter exception | PORTED | cqrs | - |
| BE-068 | BG:107 | Pattern A: DependencyRegistry DI, registry.get(token), add binding in DependencyList + factory; BaseContainer retired | DROPPED-PLANNIX | - | DI token files are Plannix-specific; generic composition-root rule in di |
| BE-069 | BG:115 | Aggregate boundary = what must be consistent together | PORTED | agg | - |
| BE-070 | BG:116 | Aggregate owns all state privately; mutations void and emit events; reads via toSnapshot only | PORTED | agg; ddd | - |
| BE-071 | BG:117 | Entities have identity and own rules; derived as getters, mutations as methods | PORTED | agg | - |
| BE-072 | BG:119 | Constructor injection, no registry/service locator in domain | PORTED | di Composition | - |
| BE-073 | BG:120 | Commands return Promise<void>; FE invalidates cache; status-ok shape tolerated | PORTED | cqrs | - |
| BE-074 | BG:121 | Events collected in aggregate, dispatched after repo.save (no phantom events) | PORTED | agg; ddd | - |
| BE-075 | BG:122 | IRepo: find + save minimum, find returns undefined; cross-aggregate coordination methods allowed as domain needs | PARTIAL | repo Standard surface | find/list/save kept; allowance for repo-owned cross-aggregate coordination methods lost |
| BE-076 | BG:123 | Serializer is the ONLY row<->domain converter; no fromRow/toRow/hydrate on repo/aggregate/entity; no relay serializer | PORTED | agg Serializer; ddd | - |
| BE-077 | BG:124 | fromRow returns entity/aggregate, toRow takes it; extra inputs trailing | PORTED | agg Serializer | - |
| BE-078 | BG:125 | Serializer exposes fromRow/toRow only; id-parsing helpers static in table file; Row types never exported from serializer | PORTED | agg Serializer | - |
| BE-079 | BG:126 | core/ never calls a serializer nor imports implementations/; rebuild via public constructor; construction from facts is create/factory | PORTED | agg; mod tree | - |
| BE-080 | BG:127 | Serializer names every Row field both sides; never `return entity.toSnapshot()` nor spread; conditional spread for optional | PORTED | agg Serializer; ddd | Mechanical check not implemented (see section 3) |
| BE-081 | BG:127 | Raw-record pass-through exception may spread with one-line comment | PORTED | agg Serializer | - |
| BE-082 | BG:128 | Domain mutator must not rebuild an entity through the serializer | PORTED | agg | - |
| BE-083 | BG:129 | QueryService: load aggregate -> toSnapshot -> project/filter -> Zod output; projections live in handler, not aggregate | PARTIAL | cqrs Engines; agg | Plugin says derivation lives in engine/entity (matches BG:231) and only prototypes inline; the "projections live in QueryService not aggregate" statement is absent. Source BG:129 vs BG:231 conflict (OPEN_QUESTIONS) |
| BE-084 | BG:130 | Soft deletes via markDeleted(), filtered at query time | PORTED | agg | - |
| BE-085 | BG:131 | In-memory repo in implementations/ as <domain>.inMemoryRepo.ts; plural implementations/; also legit production impl | PORTED | repo; mod tree | Legacy pattern-A *.repo.mock.ts note dropped (Plannix legacy) |
| BE-086 | BG:132 | Entity state read only via toSnapshot; no hasX/getZ; no state-re-exposing getter; getter only derives and reads via this.toSnapshot() | PORTED+ENFORCED | agg; ddd; grit:no-state-reexposing-getter | Grit matches `return this.#field` only; the source's smell `return this.#state.<field>` (nested member) is NOT caught (fixture bad.ts confirms) |
| BE-087 | BG:133 | New entity ids get domain prefix `<prefix>_${randomUUID()}` | PORTED | agg; ddd | - |
| BE-088 | BG:137 | constants/ file exporting functions with query params is a repo/entity/query in disguise; trigger is parametrised behaviour | PORTED | mod Static data | - |
| BE-089 | BG:139 | Static data describing an eventual entity gets full Pattern B treatment now | PORTED | mod Static data | - |
| BE-090 | BG:141 | Record type in core/domain/<entity>.entity.ts named <Entity> (not <Entity>Config) | PORTED | mod Static data | - |
| BE-091 | BG:142 | Rows in core/constants/<domain>.seed.ts typed readonly <Entity>[]; only in-memory repo imports them | PORTED | mod Static data | - |
| BE-092 | BG:143 | Retrieval via I<Domain>Repository + inMemoryRepo reading the seed | PORTED | mod Static data | - |
| BE-093 | BG:144 | Filtering/sorting live in the query handler, not exported helpers; opposite sorts are separate projections | PORTED | mod Static data | - |
| BE-094 | BG:145 | Derivation over one row on entity when a command reads it, engine when only queries do | PORTED | mod Static data | - |
| BE-095 | BG:147 | Reference module live-events | DROPPED-PLANNIX | - | Names a Plannix module |
| BE-096 | BG:151 | Read DDD_PATTERN_B.md before writing an aggregate-backed domain | DROPPED-PLANNIX | - | Pointer to Plannix doc |
| BE-097 | BG:153 | Input validation in one static class <module>.validators.ts; sync; returns cue/null or throws; no per-rule files | PORTED | cqrs Validation | - |
| BE-098 | BG:154 | All validation sync; validator never awaits or takes repo/module dep; smell static async | PORTED+ENFORCED | cqrs Validation; grit:no-static-async-method (warn) | Grit flags every static async, not only in validators |
| BE-099 | BG:155 | Aggregate built by own static create; no <X>Factory; command helpers plain functions, no single-purpose class | PORTED | agg; ddd | - |
| BE-100 | BG:159 | <X>Row = stored item incl keys in table.ts typing the table handle; never enters core; core/repos speaks entity or suffix-less record; no DAO | PORTED | repo Types | "Say why in the type's comment" for the key exception dropped |
| BE-101 | BG:160 | Domain objects expose no IO/hydration (no fromRow/fromRecord/load static); serializer returns entity not record | PORTED | agg; repo | - |
| BE-102 | BG:161 | Stored shapes (*Row/*Ref) never in module interface, command, view, flow, listener or domain test; module read returns entities | PORTED | repo Types | "Caller passes data it holds rather than module reloading" dropped |
| BE-103 | BG:162 | Stored<X>Row = sanitizer input in table file; normalizeOnRead; keyless <X>Fields | PORTED | repo Types | - |
| BE-104 | BG:163 | <X>Row lists own fields, never derived from record; Row may import value types only; Stored deltas derived from Row | PORTED | repo Types; ddd | - |
| BE-105 | BG:164 | Repo surface find/list/save with include_deleted; returns entity never ref/row/<X>With<Y> | PORTED | repo Standard surface; ddd | - |
| BE-106 | BG:164 | Filtering via list options (filter expression), not list_by_x; extra method needs one-line why | PORTED | repo; ddb Read paths | - |
| BE-107 | BG:164 | Bulk writes (detach_from_*, delete_all_*) are aggregate mutations via save | PORTED | repo | - |
| BE-108 | BG:164 | getById/safeGetById/safe_get legacy surface | PORTED+ENFORCED | aws DynamoDB; hook (safe_get in *Repo*.ts) | Known decision; hook flags safeGetById/safe_get only |
| BE-109 | BG:165 | Repo composes Db handle via ctor deps; never inherits persistence | PORTED | repo; ddb Repository shape | Plannix query-builder API (db.select().from(spec)...) dropped |
| BE-110 | BG:166 | Point read stays GetItem; select().one() is a Query | PORTED | ddb Read paths | - |
| BE-111 | BG:167 | .ascending() explicit on every list; builder defaults descending; paginate to exhaustion | PORTED | ddb Read paths | - |
| BE-112 | BG:168 | Partial updates use buildUpdateExpression(removeUndefinedDeep, skipKey); positional #f0/:v0 aliases; no hand-rolled | PORTED | ddb Writes; prq:dynamodb-update-expression | - |
| BE-113 | BG:169 | Migrations/sanitization on static <Domain>Sanitizer, never IRepo; pure in table.ts, IO healer in .sanitizer.ts | PORTED | repo Reads and legacy shapes | - |
| BE-114 | BG:170 | Pure read-boundary canonicalisation runs before Zod parse; one public entry per read path; per-field remaps and LEGACY maps private | PARTIAL | repo Reads and legacy shapes | Pure normalizeOnRead kept; "before Zod parse", one-entry-per-read-path and private-maps lost |
| BE-115 | BG:170 | `.nullable()` rejects absent key; widening persisted read schema needs backfill | PORTED | repo; ddb Read-boundary | - |
| BE-116 | BG:171 | Heal task = static healStoredRows(deps, scope) -> HealReport over StoredRowsHealer, off IRepo | PORTED | repo; ddb | StoredRowsHealer and exact signature are Plannix infra, omitted |
| BE-117 | BG:172 | Legacy types/consts live with the sanitizer; table never imports a sanitizer; smells | PORTED | repo | - |
| BE-118 | BG:173 | Repo imports sanitizer and calls normalizeOnRead in memory; `import type` back-reference keeps cycle compile-time | PARTIAL | repo | In-memory call kept; import-type cycle guard lost |
| BE-119 | BG:173 | Heal persists remapped row (idempotent overwrite) via heal-stored-data endpoint, dry-run default, module exposes healStoredRows | PORTED | ddb Read-boundary; repo | Endpoint path Plannix-specific |
| BE-120 | BG:173 | Detect "did it change" by object-ref identity, else explicit legacy predicate when method always rebuilds | MISSING | - | Portable heal detail, absent |
| BE-121 | BG:173 | Report each heal once per run (captureHealedOnRead tags); convergence = dry run healed: 0 | PORTED | ddb Read-boundary | Function name dropped |
| BE-122 | BG:173 | Registered heal tasks list; runbook SANITIZER_MONITORING.md | DROPPED-PLANNIX | - | Task registry and runbook Plannix-only |
| BE-123 | BG:173 | Before adding/when idle dry-run in all envs; 0 everywhere with no live writer = delete | PORTED | repo; ddb | - |
| BE-124 | BG:173 | e2e seed fixtures and API-client bodies are writers; grep them for legacy keys, fix in same PR | PORTED | repo; ddb | - |
| BE-125 | BG:174 | Repo reads never write; write paths never sanitize; teardown coordination is not sanitization | PORTED | repo; ddd; aws | nukeDepositsForPlan teardown exemption not stated |
| BE-126 | BG:175 | Write-back is a heal task, never read side effect or loader/QH call; smells | PORTED | repo; ddb | - |
| BE-127 | BG:176 | All read-boundary reconciliation incl. pure defaulting lives on Sanitizer; repo owns no private normalize/heal | PORTED | repo; ddb | - |
| BE-128 | BG:177 | Multi-table teardown on aggregate repo save, children before parent; leaf repo must not override delete | PORTED | agg; ddb Writes | - |
| BE-129 | BG:178 | Cross-module side effect is a published fact; B listener idempotent, rethrows, re-reads state; never two sequential repo writes | PORTED | repo; ddb Writes | "Readers tolerate the window" dropped |
| BE-130 | BG:178 | Rows landing together inside one module commit in one TransactWriteItems | PORTED | ddb Writes; aws | - |
| BE-131 | BG:179 | Two delete paths with different invariants are separate aggregate mutations, never a flag | PORTED | agg; ddb Writes | - |
| BE-132 | BG:179 | A heal never REMOVEs a ref it cannot prove belongs to the row it deletes | MISSING | - | Portable safety rule, absent |
| BE-133 | BG:183 | New env var: declare in name list, wire Secret/Parameter in stack + shared stack, update typings, restart SST | PORTED | sst New env var checklist; prq:env-name-list | - |
| BE-134 | BG:187 | Schema conventions live in schema-guidelines (enum-from-const, inline single-use z.enum, shared chunks required) | PORTED | tsc Constants; zod | - |
| BE-135 | BG:191 | Handlers depend on interfaces (IUserSettingsRepository), not concrete classes | PORTED | di Composition | - |
| BE-136 | BG:192 | .ch/.qh handler is a CLASS with ctor deps, never exported fn taking deps; `run<Thing>(deps,arg)` rejected | PORTED | di Composition; ddd | - |
| BE-137 | BG:193 | Pure no-dep helpers in same file stay functions | PORTED | di Composition | - |
| BE-138 | BG:194 | Entry method is execute (command) / handle (query); file kebab of class | PORTED | di; mod Naming | - |
| BE-139 | BG:195 | Handler never takes another handler (or factory of one) as dep; merge commands; query-on-query via composed view | PORTED | di Composition | - |
| BE-140 | BG:196 | One `private readonly deps` param property, never declare-then-assign; type <ClassName>Deps above class | PORTED | di Composition; ddd | "Don't churn legacy" note dropped |
| BE-141 | BG:197 | Derived field stays separate private readonly assigned in ctor body | PORTED | di; ddb Read paths | - |
| BE-142 | BG:199 | No `as` casts without asking | PORTED+ENFORCED | core; hook; grit:no-as-cast | - |
| BE-143 | BG:203 | Factory shape createXModule({db, other modules as thunks}); other modules legal deps except auth module | PORTED | di What a factory may be handed | - |
| BE-144 | BG:205 | Repo used by one module is built inside create*, never injected; shared repos only get a token | PORTED | di | - |
| BE-145 | BG:206 | No static config/env/secrets in factory args; repo gets table name from table spec via Db | PORTED | di; sst Composition root | - |
| BE-146 | BG:207 | Depend on an integration's service, not its client; single-use client built in service ctor | PORTED | di; sst Integrations | - |
| BE-147 | BG:208 | Nothing binds user identity at construction; partition-key repo memoised per user in module | PORTED | di | Module-methods-take-userId-first and whole-registry-module exception not stated |
| BE-148 | BG:210 | wealth-es module created once by create<Plural>Module from {db,eventStore,flags,logger}; flags port; projections folder; plannix-services never re-creates | DROPPED-PLANNIX | - | wealth-es/event-store specific wiring |
| BE-149 | BG:212 | Before adding userSub to a factory, check it isn't already arriving via the method | PORTED | di | - |
| BE-150 | BG:216 | ONE public XModule interface in internal/, re-exported by index; no *Port/*Reads subset types; consumers Pick | PORTED | di ONE public interface; ddd | - |
| BE-151 | BG:218 | Module method is a read of state or Promise<void> mutation, never both/neither; interface holds methods only | PORTED | di; ddd | - |
| BE-152 | BG:218 | Standing exemptions to read-or-void are each named so they cannot spread | PORTED | di | Plannix exemption names dropped (correct) |
| BE-153 | BG:219 | Dep field typed Pick<XModule,...> for strict subset | PORTED | di | - |
| BE-154 | BG:220 | One dep key per module, never one per slice | PORTED | di | - |
| BE-155 | BG:221 | A flow whose only dependency is one module belongs in that module | PORTED | di | - |
| BE-156 | BG:222 | Module impl composes surface under `const reads: Pick<XModule,...>`; keep annotation | PORTED | di | - |
| BE-157 | BG:223 | Shared test mock satisfies full interface; unreached methods throw; repo mock is not module mock | PORTED | di | - |
| BE-158 | BG:224 | Two entities in one module share namespace; names carry entity, no sub-objects | PORTED | di | - |
| BE-159 | BG:225 | Renaming module method: tsc misses partial fixtures through casts; run suite, grep old name | PORTED | di | - |
| BE-160 | BG:231 | Engines are static classes of composable primitives (no to<Endpoint>, no project<X>); all derivation in engine/entity, never inline in QH; guards in producing method | PORTED | cqrs Engines | - |
| BE-161 | BG:231 | Loaders are IO shells named load<Thing>Bundle | PORTED | cqrs FCIS handler shape | - |
| BE-162 | BG:232 | Engine methods take minimum input; own their domain's totals; compose intermediates internally | PORTED | cqrs Engines | - |
| BE-163 | BG:232 | Cross-domain composition in ONE composer taking Pick of blocks; no monolithic aggregate object; values threaded separately | PORTED | cqrs Engines | Roadmap names dropped |
| BE-164 | BG:232 | Total reused by 2+ callers gets a named composing method | PORTED | cqrs Engines | - |
| BE-165 | BG:232 | Smell: total taking whole EngineInput forces `as EngineInput` casts in tests | PORTED | cqrs Engines | - |
| BE-166 | BG:233 | Engines return raw domain values (0-1 fractions); x100/round/format at presentation | PORTED | cqrs Engines | - |
| BE-167 | BG:234 | Monetary read returns Money; consumer names currency via .display(); no ...InDisplayCurrency methods or twins; struct field value: Money | PORTED | cqrs Engines; prq:money-primitive | - |
| BE-168 | BG:235 | Totals sum via Money.totalInEur, never + or .add across rows; add only for invariant-pinned currency | PORTED | cqrs Engines | - |
| BE-169 | BG:236 | Ratio takes no currency, returns bare number | PORTED | cqrs Engines | "Still takes rates to pivot a mixed sum" dropped |
| BE-170 | BG:237 | Same-currency calculators stay on number; read over persisted *_in_display_currency column returns Money stamped with its stored currency | MISSING | - | Both carve-out halves absent |
| BE-171 | BG:238 | Trimming/rounding is presentation, after .display() at the wire | PORTED | cqrs Engines | - |
| BE-172 | BG:239 | `.display` without () trap: grep `\.display[^(]` before committing | PORTED | cqrs Engines | Grep not automated (section 3) |
| BE-173 | BG:240 | Reader layers stay faithful; mappers prune; derive element types from source union | PORTED | agg Read models | - |
| BE-174 | BG:244 | Under core/queries POST body = *.body.schema.ts (not .command.); response = *.schema.ts | PORTED | cqrs Schema naming; ddd | - |
| BE-175 | BG:245 | Chunk shared by 2+ queries lives in core/queries/_shared/<entity>.schema.ts, entity-named, singular | PORTED | cqrs; ddd | - |
| BE-176 | BG:245 | Older flat <domain>.common.schema.ts files: don't add new, don't churn | DROPPED-PLANNIX | - | Plannix legacy files |
| BE-177 | BG:249 | Routers live in serving app (apps/<app>/routes), module HTTP-free; shared middlewares folder | PORTED | hono; aws | - |
| BE-178 | BG:250 | Authorization is a route concern: requirePermission path-scoped .use("/x") + "/x/*"; never bare .use; handlers never resolve entitlements | PORTED | hono | - |
| BE-179 | BG:251 | Instantiate handlers per request, no singletons | PORTED | hono; aws | - |
| BE-180 | BG:252 | New endpoint ships with Bruno request same change, mirroring app, URL incl basePath; two requests for dry-run vs execute | PORTED | hono; prq:api-client-request | - |
| BE-181 | BG:253 | Don't HTTP-test plumbing routes; extract pure function; no makeXRoutes(deps?) seam only for test | PORTED | hono; wir | - |
| BE-182 | BG:257 | Composition (registry, routers, listener) not unit-tested; no carve-out for past regression or authz; verify authz on permission model | PORTED | wir; aws; test Don't test wiring | - |
| BE-183 | BG:268 | Wiring file holding logic: extract to ch/qh taking deps; entry keeps config/resolve/call/format | PORTED | wir; lam Shape | - |
| BE-184 | BG:269 | Tell: file exporting pure fn + main; splitting is the point | PORTED | wir; aws | - |
| BE-185 | BG:270 | Handler taking deps as arg is already extracted; belongs beside command handlers | PORTED | wir | - |
| BE-186 | BG:271 | Mocking the registry is not the fix; only for genuine e2e listener test | PORTED | wir; aws | - |
| BE-187 | BG:272 | Verify exemption by grep DependencyRegistry; QH constructing registry carries wiring | PORTED+ENFORCED | wir; prq:biome-no-registry-outside-wiring | Grit template is ASK-mode, container name needs setting |
| BE-188 | BG:276 | STAGE-derived values + table names in infra config module via path alias, not stack environment block; smells | PORTED | sst Config bridge; aws | - |
| BE-189 | BG:280 | Type check from repo root, never --filter | PORTED | aws Type check; prq:pre-push-typecheck | - |
| BE-190 | BG:282 | After shared-contract change force fresh check (TURBO_FORCE=true); cached consumer stays green | PORTED | aws Type check | - |
| BE-191 | PB:9-12 | Prototype fake backend mirrors real layering so graduation moves files; real backend rules win on conflict | PARTIAL | agg/cqrs "Prototype backends" markers | Plugin never states the graduation principle or that BG wins |
| BE-192 | PB:16 | Fake backend splits one file per concern with suffixes (schema, model, entity, repo, serializer, engine, primitive, ch, qh, repo.mock, mock) | PARTIAL | mod Naming (kinds) | .model.ts, .primitive.ts, .repo.mock.ts, .mock.ts suffixes absent |
| BE-193 | PB:16 | .mock.ts type-imports its shapes; read-model may value-import fixtures; mock imports stay `import type` (no runtime cycle) | MISSING | - | Portable prototype rule, absent |
| BE-194 | PB:16 | <name>.primitive.ts kept separate to swap for real _shared/primitives on graduation | DROPPED-PLANNIX | - | FE cannot reach backend primitives |
| BE-195 | PB:17 | Schema lives with the layer that owns its shape; test = producer must not import from consumer | PORTED | cqrs Schema naming | - |
| BE-196 | PB:17 | Stored row type belongs in the serializer | MISSING | - | Contradicts PB:30 and BG (table.ts); source inconsistency, plugin sensibly omits (OPEN_QUESTIONS) |
| BE-197 | PB:18 | Zod only where parsed; stored entity/row/snapshot hand-declared types; stored shape named <Entity>Row | PORTED | cqrs Schema naming; ddd | - |
| BE-198 | PB:19 | z.infer type lives only in edge file (.ch/.qh); no repo/aggregate/read model/serializer/mock consumes it; payload = Omit<Row,...> | PORTED | cqrs; ddd | - |
| BE-199 | PB:20 | Projection with no derivation inlined in .qh.ts annotated by schema type; verify annotation by breaking a field | PARTIAL | agg Read models | Inlining kept; "break one field to prove annotation is load-bearing" lost |
| BE-200 | PB:21 | Read-model methods take entities not rows, read via toSnapshot, own per-record derivations; no alias indexed off another layer's type | PORTED | agg Read models | - |
| BE-201 | PB:22 | Write payload narrows the entity; never entity = extend of payload | PORTED | agg Write payloads | - |
| BE-202 | PB:23 | Command payload names only what store can't resolve (no owner id on wire); amend carries only what changed (.partial) | PORTED | agg Write payloads | - |
| BE-203 | PB:24 | Field the form produces per-entity rides inside payload object, nullable where unused | PORTED | agg Write payloads | - |
| BE-204 | PB:25 | Read models and value primitives are static classes, no state or injected helpers | PORTED | agg Read models | - |
| BE-205 | PB:26 | Domain layer carries no seed data; seeding is mock repo's job and restored on reset() | PARTIAL | agg (no seed data) | "No seed data" kept; mock-repo owns seed/reset lost |
| BE-206 | PB:27 | Don't wrap Entity[] in aggregate adding no invariant; one row pairs with one entity | PORTED | agg Aggregate and entity | - |
| BE-207 | PB:28 | Mock repo replacing its rows array is only safe for sequential writes; use awaited for-of; atomic bulk = one repo method | MISSING | - | Portable test-double trap, absent |
| BE-208 | PB:29 | Repository owns (de)serialization; no handler calls serializer | PORTED | agg Serializer | - |
| BE-209 | PB:30 | Serializer methods fromRow/toRow never serialize/deserialize; maps itself; one row to one entity | PARTIAL | agg Serializer | fromRow/toRow and no-relay kept; "never serialize/deserialize" naming ban lost |
| BE-210 | PB:30 | Stored <Entity>Row declared in repo interface file (<module>.repo.ts) | DROPPED-PLANNIX | - | Prototype-only; prod rule puts Row in table.ts |
| BE-211 | PB:31 | ALL external entity state via toSnapshot, no exceptions; no computed read methods like capitalEur() | PORTED | agg; ddd | - |
| BE-212 | PB:32 | toSnapshot() is the name for handing state out on entity and aggregate; Serializer.toRow(x) reading x.toSnapshot() is expected | PORTED | agg | Known decision |
| BE-213 | PB:33 | Entity.create builds NEW record, mints own id (randomUUID); never rehydrates stored row | PORTED | agg | - |
| BE-214 | PB:34 | Command handler = find -> void in-place entity mutation -> save; handler never maps/filters collections | PORTED | cqrs FCIS handler shape | - |
| BE-215 | PB:35 | Withdrawing = soft delete on entity (deleted flag, markDeleted), repo read filters; flag excluded from payload type | PORTED | agg Soft delete | - |
| BE-216 | PB:35 | No repo.remove(id); bulk reset is loop over findAll; seeding is mock-repo-only seed() off the interface | MISSING | - | Prototype mock-repo detail, absent |
| BE-217 | PB:36 | Projection spreading stored shape leaks stored-only fields; drop at spread; assert Object.keys | PORTED | agg Read models | - |
| BE-218 | PB:37 | Boundary validates, handler trusts; handle(command: Command), never unknown | PORTED | agg Write payloads | - |
| BE-219 | PB:38 | Fake backend declares own contracts, never derives from FE query schema; annotate fetch fn local with FE output type to catch drift | MISSING | - | Portable prototype rule, absent |
| BE-220 | PB:39 | Fake backend resolves its own inputs (rates, profile) from mock tables; handle() takes no arg; display currency not a FE input or cache key | MISSING | - | Portable, absent |
| BE-221 | PB:40 | Prototype read soft-fails like real: safeParse, report, return unparsed data; never blank page on throw | MISSING | - | Portable, absent |
| BE-222 | PB:41 | Mocks stay next to their query; no <feature>.fixtures.ts aggregator; scenario overrides inlined | MISSING | - | Only react-query SKILL:20 "sit beside whatever they stand in for" is adjacent (FE side) |
| BE-223 | SB:9-11 | Sandbox server is a REAL backend (Postgres, Vercel preview), not the in-memory fake | DROPPED-PLANNIX | - | Sandbox-specific architecture |
| BE-224 | SB:13-15 | backend-guidelines governs the sandbox server; read it manually there | DROPPED-PLANNIX | - | Plannix path-scoping artefact |
| BE-225 | SB:19 | Postgres not DynamoDB; no @aws-sdk in server/ | DROPPED-PLANNIX | - | Sandbox persistence choice |
| BE-226 | SB:21-25 | IDocumentRepository key-addressed only; richer query = leo-design conversation, not interface addition | DROPPED-PLANNIX | - | Sandbox kernel-specific interface |
| BE-227 | SB:26-28 | Fixed sandbox subject (one pk), no real auth | DROPPED-PLANNIX | - | Sandbox-specific |
| BE-228 | SB:32 | Node runtime never Edge (pg TCP sockets) | DROPPED-PLANNIX | - | Next/pg sandbox specific |
| BE-229 | SB:34 | Client code must not import server/ (Biome noRestrictedImports) | DROPPED-PLANNIX | - | Sandbox bundle boundary |
| BE-230 | SB:36 | Pool is lazy singleton max 3; no per-request pool on Vercel | DROPPED-PLANNIX | - | Postgres sandbox specific |
| BE-231 | SB:38 | DDL checked in (schema.sql), run by hand; sandbox data droppable | DROPPED-PLANNIX | - | Sandbox-specific |
| BE-232 | SB:40-42 | Unit tests use InMemoryDocumentRepository under vitest.unit.config | DROPPED-PLANNIX | - | Sandbox test config |
| BE-233 | SB:46-58 | Feature server/ follows module boundary: index.ts only door, internal/ holds module, core, implementations | PORTED | mod Canonical tree/Public surface | - |
| BE-234 | SB:60 | Module interface is declared, never ReturnType<typeof createXModule> | MISSING | - | Portable; plugin only says "XModule interface" without banning the inferred form |
| BE-235 | SB:62-64 | Routes call module interface, never a handler directly; nothing outside internal/ imported | PORTED | di Routes are thin glue; mod Public surface | "Never a handler directly" implied by calls-the-module |
| BE-236 | SB:65-66 | Tests exercise the module interface (with in-memory repo), same surface as the route | MISSING | - | Portable test-surface rule, absent |
| BE-237 | SB:68-70 | Route constructs module per request where no registry exists | DROPPED-PLANNIX | - | apps/web has no registry |
| BE-238 | SB:72-78 | Graduation: index.ts is contract, core moves unchanged, only implementations rewritten | DROPPED-PLANNIX | - | Sandbox to plannix-services migration |
| BE-239 | SC:20 | BE schemas are source of truth for commands; FE schemas for queries | PORTED | zod Optional vs nullable | - |
| BE-240 | SC:21 | .describe("in eur") on monetary z.number() fields | PORTED | tsc Money | - |
| BE-241 | SC:22 | Shared schema chunks required and non-nullable; boundary adds optional/nullable | PORTED | zod | - |
| BE-242 | SC:23 | Read schemas prefer .nullable() over .optional() when producer always emits; BE and FE schema agree | PORTED | zod | - |
| BE-243 | SC:24 | Base/Read pair: <entity>Schema = BaseSchema.extend(computed); Base = fields a command validates | PORTED | zod Entity schema pair | - |
| BE-244 | SC:24 | Command schema is the oracle for Base; edit-only fields still Base | PORTED | zod | - |
| BE-245 | SC:24 | Base uses Read schema's field names even where command names differ | PORTED | zod | - |
| BE-246 | SC:24 | Non-object read shape (discriminated union/.and()): Base is object half, union composes on Base.extend(computed) | MISSING | - | Absent; low frequency |
| BE-247 | SC:24 | Layer-specific reduction of Read uses .omit/.extend off Read | PORTED | zod | - |
| BE-248 | SC:24 | RHF form schema is third shape, optional never nullable, declared from scratch, never derived | PORTED | zod | - |
| BE-249 | SC:24 | Two structurally identical form schemas across surfaces stay separate, not merged | MISSING | - | Absent |
| BE-250 | SC:25 | Base = Required + Nullable halves via spread; no .partial() on Base; export half only when imported; skip split if no nullable | PORTED | zod Required/Clearable/Stated | - |
| BE-251 | SC:26 | Halves live in entity's own schema file, never in a command file | PORTED | zod | - |
| BE-252 | SC:26 | wealth-es: merge schema in same file, every entity keeps Required/Clearable/Stated even if empty, get-by-id output extends it | DROPPED-PLANNIX | - | wealth-es folder specifics (also conflicts with "skip split") |
| BE-253 | SC:27 | Nullable splits into Clearable (edit may null) and Stated (null until stated); no Clearable: Nullable = Stated | PORTED | zod | Doc-comment wording dropped |
| BE-254 | SC:28 | ADD command = Required.extend(unwrapNullable(Nullable).shape); never hand-copy; .partial() is the trap | PORTED | zod Commands; prq:unwrap-nullable | - |
| BE-255 | SC:29 | Deploy-order carve-out: field added to live command ships .optional() one deploy | PORTED | zod Commands | - |
| BE-256 | SC:30 | EDIT: fields .partial(); Required never nullable; Clearable partial shape; Stated via unwrapNullable; null means clear, branch on !== undefined | PORTED | zod Commands | "Delete entity to remove a required value" dropped |
| BE-257 | SC:31 | Read schema fields .nullable() and always present, never .optional(); widen producer before schema | PORTED | zod | - |
| BE-258 | SC:31 | Reduction that can't carry a field marks it .partial() at the reduction with a comment | PORTED | zod | - |
| BE-259 | SC:32 | Repo method input type declared in repo file as derivation of record (Omit/Partial), no zod import | PORTED | zod Repo and API input types; repo Types | - |
| BE-260 | SC:33 | FE command-api input type never *Row; export mapper from the command file | PORTED | zod Repo and API input types | - |
| BE-261 | SC:34 | Commands always carry a Zod schema; FE derives type via z.infer, not hand-written union | PORTED | zod Commands | - |

## 1. Counts per status

| status | rows |
|---|---|
| PORTED | 187 |
| PORTED+ENFORCED | 16 |
| PARTIAL | 15 |
| MISSING | 18 |
| DROPPED-PLANNIX | 25 |
| **total** | **261** |

Carried (PORTED + PORTED+ENFORCED) = 203 of 261 (78%). Of the 58 non-carried rows, 25 are intentional drops, leaving 33 PARTIAL/MISSING. Loss is concentrated in two clusters: the prototype fake-backend rules (BE-191..222) and Money/heal/schema edge cases.

## 2. MISSING and PARTIAL rows ranked by importance

High = a reviewer would catch violations in PRs. Medium = occasional review catch. Low = trivia or source-inconsistent.

### High
1. BE-170 MISSING: Money carve-outs (same-currency calculators stay `number`; read over a persisted `*_in_display_currency` column returns `Money` stamped with its stored currency). Without it Claude will either wrap everything in `Money` or mis-stamp stored columns.
2. BE-132 MISSING: a heal never REMOVEs a ref it cannot prove belongs to the row it deletes (data-loss guard).
3. BE-219 MISSING: fake backend declares its own contracts, never indexes types off the FE query schema; annotate fetch local with the FE output type.
4. BE-220 MISSING: fake backend resolves its own inputs (rates/profile from mock tables); `handle()` takes no args; display currency not a FE input or cache key.
5. BE-221 MISSING: prototype read soft-fails (safeParse, report, return unparsed) instead of throwing/blanking.
6. BE-083 PARTIAL: "load aggregate -> toSnapshot -> project -> Zod output; projections live in handler" is absent, and the plugin only has the engine-side rule (source BG:129 vs BG:231 conflict, see OPEN_QUESTIONS).
7. BE-207 MISSING: mock repo read-modify-write array replacement is safe only for sequential writes (silent lost writes under Promise.all).
8. BE-114 PARTIAL: pure canonicalisation must run before Zod parse; one public entry per read path; per-field remaps private.
9. BE-222 MISSING: no per-feature `fixtures.ts` aggregator; mocks stay next to their query; overrides inlined at call site.
10. BE-051 (PORTED+ENFORCED, weak enforcement): Grit only demands a `default`, not the `never` exhaustiveness assignment that the source treats as the point.

### Medium
11. BE-234 MISSING: module interface is declared, never `ReturnType<typeof createXModule>`.
12. BE-236 MISSING: tests exercise the module interface (in-memory repo), same surface as the route.
13. BE-193 MISSING: `.mock.ts` type-only imports so the read-model/mock pair has no runtime cycle.
14. BE-216 MISSING: no `repo.remove(id)`; bulk reset loops `findAll`; seeding is a mock-repo-only `seed()` off the interface.
15. BE-205 PARTIAL: seeding/reset belong to the mock repo, not the domain layer.
16. BE-060 PARTIAL: `_shared/flows` shape (`<Name>Command`, `<Name>CommandDeps`, `flows.validators.ts`, folder).
17. BE-075 PARTIAL: repo-owned cross-aggregate coordination methods allowed as the domain needs.
18. BE-192 PARTIAL: prototype suffix inventory (`.model.ts`, `.primitive.ts`, `.repo.mock.ts`, `.mock.ts`).
19. BE-191 PARTIAL: prototype graduation principle and "real backend rules win on conflict".
20. BE-199 PARTIAL: prove the schema-type annotation is load-bearing by breaking a field and seeing tsc fail.
21. BE-052 PARTIAL: generic-over-provider handlers still get their own module method that switches on provider.
22. BE-036 PARTIAL: forbidden folders under `core/` (`services/ ports/ loaders/ adapter/ serialization/ _shared/`).
23. BE-042 MISSING: no `...ReadModel` class names (calculators are engines); plugin vocabulary opposes this.
24. BE-246 MISSING: Base is the object half when the read shape is a union/intersection.
25. BE-004 MISSING: emoji log prefixes (saved/searching/failed).

### Low
26. BE-120 MISSING: heal change-detection by object-ref identity vs explicit predicate.
27. BE-118 PARTIAL: `import type` back-reference for repo<->sanitizer cycle.
28. BE-209 PARTIAL: fromRow/toRow naming vs serialize/deserialize (prototype).
29. BE-249 MISSING: identical form schemas across surfaces are not merged.
30. BE-047 PARTIAL: hyphenated-kind file names (`x-schema.ts`) banned.
31. BE-018 PARTIAL: `.request/.query/.response.schema.ts` suffix triple.
32. BE-054 PARTIAL: exempt dispatcher class stays in `internal/`.
33. BE-030 MISSING: local `xDeps` thunk in the composed-views hub.
34. BE-196 MISSING: "Row type belongs in the serializer" (PB:17), deliberately absent: contradicts PB:30 and BG table.ts rule.

## 3. MECHANICAL-NOT-ENFORCED

Rules checkable by grep or Biome that no hook, Grit rule or guard template implements. (Already enforced and therefore excluded: casts, undefined assignment, single-letter names, console.log/warn, Scan, dynamic error message, `__test__`, `safe_get`, vendor SDK import, `new DependencyRegistry`, deep module imports, repository file naming, cross-module queries, state-reexposing getter in its `#field` form, switch without default.)

| rule (id) | check | regex / Grit idea |
|---|---|---|
| Serializer pass-through (BE-080) | grep in `*.serializer.ts` | `return\s+\w+\.toSnapshot\(\)` or `\.\.\.\w+\.toSnapshot\(\)` or `\.\.\.state\b` inside `toRow` |
| Getter re-exposing nested state (BE-086) | extend `no-state-reexposing-getter.grit` | match `get $n() { return this.#state.$n }`: `JsStaticMemberExpression(object = JsStaticMemberExpression(object = JsThisExpression(), member = JsPrivateName()), member = $m)` where getter name equals `$m` |
| Exhaustive switch really exhaustive (BE-051) | strengthen `no-switch-without-default.grit` | require default clause body to contain `const _exhaustive: never` (`$switch <: contains `const $_: never = $_``) |
| `.display` without call (BE-172) | grep on diff | `\.display(?![\w(])` |
| Currency in method name (BE-167) | grep `*.engine.ts` | `\b\w+In(Display|Plan)Currency\s*\(` |
| Display scaling in engines (BE-166) | grep `*.engine.ts` | `\*\s*100\b|Math\.round\(|\.toFixed\(` |
| `+`/`.add` across Money rows (BE-168) | Grit | `$arr.reduce(($acc, $row) => $acc.add($row.$_), $_)` |
| Engine called in repo (BE-044) | grep `*.repo.ts`, `*.dynamoRepo.ts`, `*.inMemoryRepo.ts` | `\b[A-Z]\w*Engine\.` |
| core imports implementations / serializer (BE-079) | grep `**/core/**` | `from\s+["'][^"']*implementations/|Serializer\.(fromRow|toRow)` |
| Hydration statics on domain objects (BE-101) | grep `*.entity.ts`, `*.aggregate.ts`, `*.repo.ts` | `static\s+(fromRow|fromRecord|load|hydrate)\b|\b(toRow|toRecord)\s*\(` |
| Serializer extra statics (BE-078) | Grit/grep in `*.serializer.ts` | `static\s+(?!fromRow\b|toRow\b)\w+\s*\(` |
| Row types exported from serializer (BE-078) | grep `*.serializer.ts` | `export\s+(type|interface)\s+\w+Row` |
| Row derived from record (BE-104) | grep `*.table.ts` | `type\s+\w+Row\s*=\s*\w+\s*&|type\s+\w+Row\s*=\s*\w+;` and import of the entity file |
| Legacy types outside sanitizer (BE-117) | grep serializer/entity/repo | `\b(Legacy|Deprecated)\w+|LEGACY_\w+` |
| Private normalize/heal on repo (BE-127) | grep `*Repo.ts` | `private\s+(async\s+)?(normalize|heal)\w*` |
| Sanitizer called from write path (BE-125) | grep `*.ch.ts` | `Sanitizer\.` |
| Repo inheriting persistence (BE-109) | grep `*Repo.ts` | `class\s+\w+\s+extends\s+\w*(Repo|Repository|Base)\w*` |
| list_by_x methods (BE-106) | grep `*.repo.ts` | `\blist_by_\w+` |
| Select without explicit ascending (BE-111) | Grit | `$db.select().from($_).where($_)` not followed by `.ascending()`/`.descending()` |
| Handler as free function with deps (BE-136) | grep `*.ch.ts`, `*.qh.ts` | `export\s+(async\s+)?function\s+run\w*\(\s*deps\b` |
| Declare-then-assign ctor (BE-140) | Grit | `constructor($p) { this.$f = $p }` where class has a `private readonly $f` field |
| Handler depends on handler (BE-139) | grep `*Deps` types | `:\s*\w+(Command|QueryHandler)\b` inside `type \w+Deps` |
| Command execute typed with envelope (BE-067) | grep `*.ch.ts` | `execute\([^)]*z\.infer<typeof\s+\w+EnvelopeSchema>` |
| `<X>Factory` class (BE-099) | grep `core/domain` | `class\s+\w+Factory\b` |
| Static async validators (BE-098) | grep `*.validators.ts` | `static\s+async` |
| Bare uuid entity id (BE-087) | grep `*.entity.ts`, `*.aggregate.ts` | `id:\s*randomUUID\(\)` (missing `\`prefix_${...}\``) |
| `_public/` dir or `*.dto.ts` (BE-023) | `find` | `-name '*.dto.ts' -o -type d -name _public` |
| Re-export of imported symbol (BE-019) | grep non-index files | `^export\s*\{[^}]*\}\s*from` outside `index.ts`, or `import \{ (\w+) \}` followed by `export \{ \1 \}` |
| PascalCase or hyphenated-kind file (BE-046/047) | `find` | `[A-Z]\w+\.(ts)$` under `modules/`; `-(schema|engine|repo|serializer|read-model)\.ts$` |
| Test mirror naming (BE-045) | find in `__tests__` | `^[A-Z]` or `^[a-z-]+\.test\.ts` lacking the subject's `.ch/.qh` kind |
| Route builds a handler inline (BE-027) | grep `**/routes/**` | `new\s+\w+(QueryHandler|Command)\(` |
| Route imports domain constants / ch classes (BE-055) | grep `**/routes/**` | `from\s+["'][^"']*(core/constants|\.ch)["']` |
| Bare `.use(requirePermission(...))` (BE-178) | grep `**/routes/**` | `\.use\(\s*requirePermission` (path-less) |
| Route factory with test-only deps seam (BE-181) | grep routes | `make\w+Routes\(\s*deps\?` |
| `z.infer` outside edge files (BE-198) | grep non-`.ch`/`.qh` | `z\.infer<` in `*.repo.ts|*.serializer.ts|*.entity.ts|*.engine.ts|*.mock.ts` |
| Enum type via z.infer (tsc rule, BE-134) | grep | `z\.infer<typeof\s+\w+(Type|Kind)Schema>` for `z.enum` schemas |
| `.partial()` on a Nullable half (BE-254) | grep `*schema*.ts` | `NullableSchema\.partial\(` |
| Read schema `.optional()` (BE-257) | Grit on `*.qh.ts`/`*.schema.ts` response schemas | `$f: z.$_.optional()` in read-schema objects |
| Constants file exporting query functions (BE-088) | grep `core/constants/*.ts` | `export\s+(async\s+)?function\s+\w+\(\s*\w+` or `export const \w+ = \(\s*\w+` |
| `<Entity>Config` record type (BE-090) | grep `core/constants` | `export type \w+Config\b` |
| Stage ternary / `.tableName` in stack (BE-188) | grep `infra/**/*Stack*.ts` | `process\.env\.SST_STAGE\s*===|environment:\s*\{[^}]*\.tableName` |
| `ReturnType<typeof createXModule>` (BE-234) | grep | `ReturnType<typeof\s+create\w+Module>` |
| Static config in factory args (BE-145) | grep `*.module.impl.ts` | `create\w+Module\(\{[^}]*(tableName|priceId|couponId|stage)\w*\s*:` |
| Mock rows reassign (BE-207) | grep `*.repo.mock.ts`/in-memory | `this\.rows\s*=\s*this\.rows\.(map|filter)` combined with `Promise\.all` callers |
| Per-feature fixtures aggregator (BE-222) | `find` | `-name '*.fixtures.ts'` outside `__fixtures__/` |
| Spread of stored shape in projection (BE-217) | grep `*.qh.ts` | `\{\s*\.\.\.row\b` |
| New endpoint without .bru (BE-180) | script | each new `router.(get|post)\(` path has a matching `bruno/**/*.bru`; diff-level check |
| Emoji log prefix absent (BE-004) | grep | `logger\.log\(\s*"(warning|info)",\s*`[^📦🔍❌✅]` (if the rule is ever ported) |

## OPEN_QUESTIONS

1. Source inconsistency on where `<Entity>Row` lives: BG:159 says `implementations/<plural>.table.ts`; PB:17 says "the stored row type belongs in the serializer"; PB:30 says "declared in the repo interface file". The plugin follows BG (table file). I classified PB:17 as MISSING (BE-196) and PB:30 as DROPPED-PLANNIX (BE-210); confirm that is the intended reading.
2. BG:129 ("projections live in QueryService, not aggregate") vs BG:231 ("all derivation lives in an Engine/entity method, never inline in the QH") vs PB:20 (prototype inlines projection). The plugin keeps BG:231 and the prototype exception. BE-083 is PARTIAL on that basis; decide whether BG:129 is stale.
3. Vocabulary: BG:78 bans `...ReadModel` class names (read model = stored projection), but PB:25 and the plugin (`agg` "Read models and value primitives") use "read model" for static calculator classes. BE-042 is MISSING; confirm which meaning to keep.
4. BG:26 vs SC:26 on the Required/Clearable/Stated split: SC:25 says skip the split when Base has no nullable fields, SC:26 (wealth-es) says every entity keeps all three even when empty. I classified the wealth-es clause DROPPED-PLANNIX (BE-252).
5. Grit/guard-test items are counted ENFORCED when a template exists, although they only bite after installation via prereqs (ASK-mode guards require answers first). If you want "ENFORCED" to mean "active by default", only the hook-backed rows (BE-005, 011, 045 partial, 108, 142) would qualify.
6. BE-024, BE-049, BE-068, BE-148 mix Plannix specifics with a generic kernel that the plugin does carry elsewhere; counted DROPPED-PLANNIX with the generic part noted. Say if you prefer them PORTED.
