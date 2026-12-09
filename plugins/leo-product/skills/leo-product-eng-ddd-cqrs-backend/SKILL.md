---
name: leo-product-eng-ddd-cqrs-backend
description: Use when writing or reviewing backend TypeScript organised as DDD/CQRS modules with constructor DI - module folders and public index, aggregates and entities, serializers, repositories, command and query handlers, engines, module interfaces, or read-schema naming.
---

# DDD + CQRS + FCIS backend conventions

Assume TypeScript, one folder per module, constructor DI. Detail lives in `references/`; read the matching file before writing that kind of code.

## Module boundary and layout
Read `references/module-layout.md` before working on this topic.

## Aggregates, entities, serializers
Read `references/aggregates-entities-serializers.md` before working on this topic.

## Repositories
- **Standard surface is `find` / `list` / `save`.** `find` returns the entity or `null`; `list` returns live ones, soft-deleted only on request; every method returns the entity the repo manages.
- **`<X>Row` is the stored item, lists its own fields, never leaves `implementations/`.** The domain speaks entities or a suffix-less record from `core/domain/<entity>.entity.ts`.
- **Reads never write; writes never sanitize.** Legacy reshaping is a pure `normalizeOnRead`; write-back is a separate heal task, never an `IRepo` method.
- **A repo composes its db handle; it never inherits persistence, and never calls an engine.**
- **A module's `implementations/` holds only its own persistence, never an adapter wrapping another module or an external service.** Other modules' and services' facts are read through the other module's public interface (`references/di-and-module-interfaces.md`) or passed in as input; prefer an event for anything that needs no answer now.
- Detail: `references/repositories.md`.

## Third-party integrations
Adapter for a vendor (SDK, HTTP API, webhook): read `references/third-party-integrations.md` and the repo's `INTEGRATIONS_GUIDE.md` first.

## DI and module interfaces
- **Handlers are classes**: `constructor(private readonly deps: XDeps)`, `execute` (command) or `handle` (query). Never `run(deps, arg)` free functions, never one handler depending on another. A class's deps are other classes (repository, injected module, composed view), never functions, callbacks or ports (no port type, loader or `make…Production` factory is passed or built as a dependency: type the dep as `Pick<TheModule, "method">` or a class, and keep the logic as private methods of the handler. Wrong: `generate-roadmap-report-ports.ts` returning `loadInsurerLogos`/`getAdvisorProfile` functions; right: the flow takes `brandLogosCatalog: Pick<BrandLogosCatalog, "resolveTileUrlsByName">` and calls it); callers give commands, not functions. A flow's inline deps are only injected modules or composed views from `DependencyRegistry`; it builds the command inside `execute`.
- **One public interface per module** (`XModule`); consumers narrow with `Pick<XModule, ...>`, one dep key per module. No `*Port` subset types.
- **A module method is a read of state or a `void` mutation, never both.** Projections joining modules, and any DTO built over one module's state, live in composed views.
- **No static config, env or user identity in a factory's args**; identity rides on the method (except a partition-key repo's constructor state).
- **Command and query handlers are injected with repositories only** (the data access layer): another module's facts arrive through a read-only repository in `core/repos` or the other module's public interface, never a service. The current time is not a dep; it arrives as `now` on the command/query input, set by the route.
- **Removing an aggregate other modules reference emits a domain event; a listener in the referencing module clears the reference.** The remove handler never calls across modules, and the idempotent listener survives redelivery.
- **Per-call context (stage, now, actor, signal) is a parameter of `execute`/`handle`, never a constructor dependency:** `execute(msg, {stage})`, not `deps.stage`. Deps are collaborators only.
- **Name a command, query or flow for the business outcome, never the technology or trigger:** `GiveUpRoadmapGeneration`, not `RunRoadmapDlqConsumer`; no queue, DLQ, cron, lambda, worker or handler words in the name.
- **A side effect on another module (email, analytics, a credit grant) is an event effect or a cron step, not a module dependency.** The command publishes a fact (ids only); keep a read port only when its answer decides the synchronous outcome.
- **No module takes a port or loader reaching another module.** Cross-module data comes via a `_shared/flows` flow as values (`references/guard-module-boundary.md`).
- **Track an analytics event through a feature tracking port and adapter outside the module (`analytics/<feature>/`), fired by a listener effect.** One typed method per event, a fixed insert id per business fact, `occurredAt` as the event time, ids only in properties, and a best-effort adapter that logs without person data and never throws.
- Detail: `references/di-and-module-interfaces.md`.

## CQRS and FCIS
- **Commands never return data**; data-returning operations are queries.
- **Every handler is load -> (validate) -> business logic -> save -> (publish), each step its own private method** (`load`, `validate`, `save`, `publish`) beside `execute`/`handle`. Left out only when the handler genuinely lacks that step; validation is sync over fetched data; any other method is logic on the entity, engine or value object.
- **Engines are static classes of pure math**; lookups and mappings are not engines. Return raw domain values; scaling and formatting are presentation.
- **Per-command folder** `core/commands/<name>/<name>.ch.ts`, one class each; the route switches on the discriminator into named module methods, ending with an exhaustiveness guard.
- **Name commands and queries as use cases in the product's own words (screaming architecture).** Someone new must grasp the processes by reading the `commands/` and `queries/` folder names alone (`buy-gift-pack`, `give-roadmap-to-friend-by-email`), never a CRUD verb, technical verb or storage noun. 4-5 words beat a short name that hides the use case.
- **No try/catch in application or domain code:** errors propagate and are caught once in the wiring layer (router, listener, cron entry), which maps, reports and isolates per item. Handlers stay pure; no failure is swallowed mid-flow.
- **A no-op is decided inside the command, not by a pre-check in the effect or route.** The handler returns the `noop` outcome itself, so every caller gets the same guard and the wiring stays a one-line call.
- **An adapter fetches and maps; a rule over the fetched facts is a pure function in `core/domain`.** What counts as a paid plan or a first-year window is decided there and called by the adapter or view, testable without I/O.
- **Optimistic-lock retry belongs to the wiring layer.** A handler lets `ConcurrentUpdateError` propagate; listener redelivery or the cron rerun replays the whole load-decide-save.
- **An expected business refusal is a returned status (`Result` or a string union) that the wiring maps and logs.** A handler throws only for broken invariants and infrastructure failures, and never logs.
- **A port whose answer depends on time takes `now` as a required parameter.** An adapter never defaults it to the clock, so the answer is reproducible.
- **A mutator never mints randomness.** A token or id a mutation needs is generated in the handler and passed in; only `static create` mints its own id.
- **No `process.env` in `core/`.** Stage, flags and config are read by the wiring layer or the adapter that needs them, never by a handler, entity or engine.
- **Every command handler is load a bundle, then a pure decision, then save and publish.** `execute` reads as those three visible steps: all facts read up front into one bundle, entity/engine/VO methods decide without I/O, then one save and publish; no read after a decision, no write before validation.
- **Every query handler is load a bundle, then a pure projection, then return.** All facts read up front into one bundle; shaping, filtering and derivation is a pure function over it (no read after a decision, no I/O or logging in the projection); the same shape as a command minus save and publish.
- **Never log in the application layer (handlers, flows), above all not once per loop item.** A sweep collects failures as data and throws one error carrying ids and error names; the wiring layer logs once. Logger port, levels and aggregate log: `leo-product-eng-serverless-backend` (Lambda handlers).
- Handler files and module writes follow the same shape; layout, file contents and flows-vs-commands detail: `references/cqrs-and-fcis.md`.

## Before wiring or designing
Grep a repo's writers and other consumers before wiring it into a new read, trace data provenance before reusing another module's read model, and leo-design from what the frontend caller sends: `references/design-evidence.md`.

## Schemas
- Zod conventions (Base/Read pair, nullable vs optional, command derivation): see the `leo-product-eng-zod-schema-rules` skill. Enum and constant naming: `leo-product-eng-typescript-rules`.
- **A schema chunk shared by 2+ queries lives in `core/queries/_shared/<entity>.schema.ts`**, named for the entity, never imported sideways from a sibling query's file.
- **POST body schema is `*.body.schema.ts`; response is `*.schema.ts`**; `.command.` is reserved for mutations.
- **Zod only where something is parsed** (command union, query output). In prototype backends the internal shapes (entity, row, snapshot) are hand-declared types and a `z.infer` type stays in its edge file; entity schemas otherwise follow `leo-product-eng-zod-schema-rules`.

## Refactoring an existing module
Read `references/refactor-module.md` (order, gates, scope per PR) and `references/refactor-target-shape.md` (surface, repo primitives, entity, `Money`, handlers) before moving a module onto this shape.

## References — folded prereq rules
- **Module boundary guard** (`references/guard-module-boundary.md`): detection, where to place, how to implement the boundary guard test.
- **Module cycle guard** (`references/guard-module-cycles.md`): detection, where to place, how to implement the DAG cycle guard test.
- **Repository naming guard** (`references/guard-repository-naming.md`): detection, where to place, how to implement the naming guard test.
- **Cross-module query guard** (`references/guard-cross-module-queries.md`): detection, where to place, how to implement the composed-views guard test.
- **Module and event-sourced subdomain generators**: use `leo-product:leo-product-eng-scaffold-backend-module`.
