# Concept table

One row per concept: what it means, the key a repo defines, an example value and the skills that read it. A skill cites the concept (the key in backticks), never a product. Protocol for an undefined key: `SKILL.md`.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| Where feature PRs land | `Base branch` | `staging` | every git flow skill |
| Receives every base merge | `Integration branch` | `dev` | the `release` module (promote), the `branch-flow` module (backport), the `release` module (hotfix) |
| Production ships from | `Release branch` | `master` | the `release` module (promote) |
| Issue tracker and its key | `Tracker`, `Tracker key` | `Linear`, `DEV` | the `release` module (promote), the `branch-flow` module (preflight) |
| Statuses only a human sets: no skill changes or proposes them | `Human-only statuses` | `Released Prod / Completed` | the `release` module (promote), the `product-management` module (prd-to-tracker), the `product-management` module (create-tracker-issue), the `branch-flow` module (preflight) |
| Error-monitoring tool | `Error monitoring` | `Sentry` | the `release` module (promote), the `error-triage` module (prod), the `release` module (ship), the `release` module (stage-ops) |
| Paths whose change triggers a backend deploy | `Backend paths` | `apps/api/**, infra/**` | the `release` module (promote) |
| Error-monitoring org, environments and excluded projects | `Error monitoring org`, `Prod environments`, `Non-prod environments`, `Excluded projects` | `acme`, `prod, vercel-production`, `staging, dev`, `legacy-app` | the `error-triage` module (prod), the `error-triage` module (nonprod) |
| A repo script that does the triage | `Triage script` | `node scripts/triage.mjs` | the `error-triage` module (prod), the `error-triage` module (nonprod) |
| Product analytics tool, its projects and the repo's event rules | `Analytics`, `Analytics projects`, `Tracking guidelines` | `Mixpanel`, `prod 123, non-prod 456`, `docs/TRACKING.md` | the `codebase-health` module (analytics-tracking) |
| Domain ownership rules a spec must respect | `Domains` | `billing owns payments; sales views live in internal web` | the `product-management` module (idea-to-prd) |
| Support inbox, its knowledge reference and ids | `Support inbox`, `Product knowledge`, `Support knowledge ids` | `Intercom`, `docs/product-model.md`, `wrapper skill` | the `support-content` module, the `design` module (ui-prototype) |
| Status an issue gets after the base merge, and the bug-backlog project | `Status after base merge`, `Bug backlog project` | `Released Staging`, `Zero Bug Backlog` | the `release` module (ship) |
| Local quality gates | `Typecheck command`, `Related-test command` | `pnpm check`, `pnpm test` | the `release` module (ship) |
| Where infra commands run, the infra build command and the cloud region | `Infra directory`, `Infra build command`, `Cloud region` | `infra`, `sst build --stage <stage>`, `eu-central-1` | the `release` module (stage-ops), the `release` module (stage-ops) |
| Language of issues and product pages | `Issue language` | `Italian` | the `product-management` module (prd-to-tracker), the `product-management` module (idea-to-prd) |
| How to confirm a release deployed | `Release deploy checks` | `workflow deploy-prod.yml; deployment Production` | the `release` module (promote) |
| Which cloud account a task needs | `Cloud account check` | `aws sts get-caller-identity --query Account --output text` | the `branch-flow` module (preflight) |
| API client that holds the endpoint requests, and the folder it keeps them in (Bruno, Hurl, Postman or plain `.http`) | `API client`, `API client path` | `Bruno`, `bruno` | the `backend-standards` module (serverless), the `agent-tooling` module (fold-corpus) |
| Web source directory | `Web source path` | `apps/web/src` | the `test-practice` module (suite-audit) |
| E2E spec directory | `E2E spec path` | `apps/web/e2e/ui` | the `test-practice` module (suite-audit) |
| Persisted data store and its read-only access | `Data store` | `DynamoDB; read-only profile in personal memory` | the `release` module (schema-migration) |
| Identity stores to cross-check users | `Identity stores` | `BetterAuth Postgres, Cognito` | the `release` module (schema-migration) |
| Window to quarantine a flaky test, where catches are logged, and the marker for critical journeys | `Flaky quarantine window`, `Test catch log`, `Critical journeys marker` | `24 hours`, `.docs/raw-sources/web/test-catch-log.md`, `@critical tag` | the `test-practice` module (architecture) |
| Persisted query-cache allowlist and the e2e fault helpers | `Persisted cache allowlist`, `Network fault helpers` | `query-persist-allowlist.ts`, `e2e/_fixtures/network-faults.ts` | the `engineering-review` module (load-speed) |
| Check that every fetching surface has a `Loading` story | `Loading story check` | `pnpm skeleton-stories` | the `frontend-standards` module (react-components) |
| Hook components call to emit analytics events | `Tracking hook` | `useTracking()` | the `codebase-health` module (analytics-tracking) |
| Wiki folder, index file, raw sources, language, layout, external sources and protected paths | `Wiki directory`, `Wiki index file`, `Wiki raw sources`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths` | `.docs/wiki/`, `WIKI.md`, `.docs/raw-sources/**`, `Italian` |
| Where DDD modules live, the folder of server functions and the import alias | `Module root`, `Server functions folder`, `Import alias` | `src/lib`, `src/server`, `#/` | the `frontend-standards` module (app-routing), the `backend-standards` module (ddd-cqrs) |
| Which coder owns which paths, extra inputs for UI-diff reviews and the deploy environments | `Routing`, `Review inputs for UI diffs`, `Environments` | `apps/web → frontend coder`, `leo-design doc and screenshots`, `dev, staging, prod` | the `tech-lead` module, the `engineering-review` module |
| Where worktrees live (default `<repo root>/.claude/worktrees`) and what a new one needs | `Worktrees folder` | `.claude/worktrees` | the `branch-flow` module (git-flow), the `management-playbook` module (playbook) |
| Catch-all tracker project for CI, tooling and housekeeping PRs | `Housekeeping project` | `Chores` | the `release` module (ship) |
| Folder for specs and plans (gitignored, never committed) | `Plans folder` | `.docs/plans-local/` | the `error-triage` module (prod), `leo-constitution-superpowers-stand-ins`, the `coding-standards` module (principles), the `codebase-health` module (declutter) |
| Lint and dead-code commands, the package manager and its directory flag | `Lint command`, `Dead-code command`, `Package manager` | `pnpm lint`, `pnpm knip` and `pnpm sherif`, `pnpm -C <dir>` | the `branch-flow` module (pr-hygiene), the `codebase-health` module (declutter), the `release` module (hotfix), the `backend-standards` module (scaffold-module) |
| Frontend source roots and the language of user-facing copy | `Frontend paths`, `Copy language` | `apps/web`, `Italian (curly ’)` | the `engineering-review` module (convention-audit) |
| E2E scripts, spec folders and the isolated-units workflow | `E2E values` | `playwright.ui.config.ts, e2e/ui/` | the `test-practice` module (architecture), the `implementation` module (spec-driven) |
| Whether CI skips draft PRs, and the host that builds and deploys | `CI skips drafts`, `Deploy host` | `yes`, `Vercel` | the `ci-repair` module, the `branch-flow` module (git-flow), the `verification` module (debug-and-verify) |
| Repositories searched for leo-design references and the repo's own conventions skill | `Design repositories`, `Conventions skill` | `a list of repos`, `leo-working-with-<repo>` | the `design-review` module (critique), the `coding-standards` module (principles) |
| Formatter and lint style the repo enforces | `Formatter settings` | `Biome: 2-space indent, single quotes, trailing commas; lint-staged on commit` | the `implementation` module (spec-driven) |
| Team chat tool and the format of a thread title | `Team chat`, `Thread title format` | `Slack`, `🧵 <topic> e <request> @person` | the `working-aids` module (team-messages) |
| Where Storybook runs and the command that starts it narrowed to stories | `Storybook directory`, `Storybook start command` | `apps/web`, `STORYBOOK_STORIES_GLOB='<globs>' pnpm exec storybook dev -p <port> --no-open` | the `working-aids` module (dev-servers) |
| The dev servers, their log patterns, the env files a worktree needs and extra preflight | `Dev servers`, `Local env files`, `Dev server preflight`, `Install command` | `pnpm web (ready: Ready in)`, `apps/web/.env.local`, `docs/dev-server-preflight.md`, `pnpm install --frozen-lockfile --prefer-offline` | the `working-aids` module (dev-servers) |
| Secret storage, how a secret is set, where functions bind secrets and how reads are eager or lazy | `Secret store`, `Secret set command`, `Secret binding`, `Secret read modes` | `AWS SSM`, `gh workflow run set-secret.yml`, `bind: list in infra/stacks/api.ts`, `getSecret vs getSecretLazy` | the `release` module (stage-ops) |
| Design system artifact and doc, the decision page, where UI decisions are stored and the skill that exports them | `Design system artifact`, `Design system doc`, `Decision page name`, `UI decisions folder`, `UI decision skill` | `the product leo-design system`, `DESIGN.md`, `Decided`, `.docs/decisions/ui/`, `a repo skill` | the `design` module (ui-prototype) |
| Published audit artifact of the e2e corpus | `E2E audit artifact` | `an artifact URL` | the `test-practice` module (suite-audit) |
| Worked-example modules for a refactor and the check that the wire contract did not change | `Refactor reference modules`, `Wire contract check` | `cash and alternatives modules (paths and PRs)`, `balanced add and remove of wire keys in the diff` | the `backend-standards` module (ddd-cqrs) |
| Where application logs are read | `Log store` | `CloudWatch` | the `verification` module (debug-and-verify) |
| Component and token reuse rules a prototype must follow | `Component reuse rules` | `a repo reference` | the `design` module (ui-prototype) |
| Folder map, UI project and class-to-folder rules of the e2e corpus | `E2E audit layout` | `a repo reference` | the `test-practice` module (suite-audit) |

Add a concept here when a second skill needs it; a skill that needs a key not listed adds a row in the same change.

## Policy keys
How the repo wants a behavior to run. Each has a default, so an undefined policy key never stops a skill; a repo sets one only to change it.

| Concept | Key | Values (default first) | Used by |
|---|---|---|---|
| When the root typecheck runs | `Typecheck policy` | `gates` (filtered while iterating, root `Typecheck command` at ship, pre-PR and rebase), `pre-push hook` (the agent never runs the root check), `every change` | every skill that runs a root typecheck (the `implementation` module (spec-driven), the `release` module (ship), the `branch-flow` module (pr-hygiene), the `release` module (hotfix), the `codebase-health` module (declutter), the `branch-flow` module (git-flow) and others) |
| Whether the agent waits on CI | `CI wait policy` | `advisory` (push, arm one watch, start the next task), `wait` (stop until CI is green) | the `tech-lead` module, the `ci-repair` module, the `branch-flow` module (git-flow) |
| Where the feature map lives | `Feature map` | `FEATURE_MAP.md` | the `working-aids` module (feature-map), the `tech-lead` module |
| How many subagents the Safe budget allows | `Safe agent cap` | `1`, any number | the `tech-lead` module |
| UI PR screenshots | `UI PR screenshot policy` | `never` (end the report with an offer), `before-after` (capture before and after at stated widths) | the `tech-lead` module |
| Persistence store | `Database` | `DynamoDB` | the `agent-tooling` module (fold-corpus) |
| Infrastructure-as-code tool | `IaC tool` | `SST` | the `agent-tooling` module (fold-corpus) |
| Unit and integration test runner | `Test runner` | `vitest` | the `agent-tooling` module (fold-corpus) |
| Browser end-to-end test runner | `E2E test runner` | `Playwright` | the `agent-tooling` module (fold-corpus) |
| Runtime schema library | `Schema library` | `zod` | the `agent-tooling` module (fold-corpus) |
| Linter and formatter | `Linter` | `Biome` | the `agent-tooling` module (fold-corpus) |
| UI framework | `UI framework` | `React` | the `agent-tooling` module (fold-corpus) |
| Web framework | `Web framework` | `Next.js` | the `agent-tooling` module (fold-corpus) |


## Optional keys (harness names)

Setup and the session warning do not require these. Unset, the names in `docs/raw_sources/harness-mapping.md` apply (Claude Code: `AskUserQuestion`, haiku, sonnet, opus). Set one to rename it for the harness this repo is used with; the `tech-lead` module agent applies it to its harness mapping.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| The tool that puts a question to the person with options | `Ask-user tool` | `AskUserQuestion` | the `tech-lead` module, every skill that says `ask-user` |
| Model tiers used when naming a subagent model | `Cheap model`, `Standard model`, `Strong model` | `haiku`, `sonnet`, `opus` | the `tech-lead` module, every skill that names `cheap`, `standard` or `strong` |
