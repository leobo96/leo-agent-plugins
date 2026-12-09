# Concept table

One row per concept: what it means, the key a repo defines, an example value and the skills that read it. A skill cites the concept (the key in backticks), never a product. Protocol for an undefined key: `SKILL.md`.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| Where feature PRs land | `Base branch` | `staging` | every git flow skill |
| Receives every base merge | `Integration branch` | `dev` | the `leo-platform` module (promote), the `leo-platform` module (backport), the `leo-prodops` module (hotfix) |
| Production ships from | `Release branch` | `master` | the `leo-platform` module (promote) |
| Issue tracker and its key | `Tracker`, `Tracker key` | `Linear`, `DEV` | the `leo-platform` module (promote), the `leo-platform` module (preflight-checks) |
| Statuses only a human sets: no skill changes or proposes them | `Human-only statuses` | `Released Prod / Completed` | the `leo-platform` module (promote), the `leo-product` module (pm-prd-to-tracker-work), the `leo-product` module (pm-create-tracker-issue), the `leo-platform` module (preflight-checks) |
| Error-monitoring tool | `Error monitoring` | `Sentry` | the `leo-platform` module (promote), the `leo-prodops` module (prod-error-triage), the `leo-platform` module (ship), the `leo-platform` module (sst-stage-ops) |
| Paths whose change triggers a backend deploy | `Backend paths` | `apps/api/**, infra/**` | the `leo-platform` module (promote) |
| Error-monitoring org, environments and excluded projects | `Error monitoring org`, `Prod environments`, `Non-prod environments`, `Excluded projects` | `acme`, `prod, vercel-production`, `staging, dev`, `legacy-app` | the `leo-prodops` module (prod-error-triage), the `leo-prodops` module (nonprod-error-triage) |
| A repo script that does the triage | `Triage script` | `node scripts/triage.mjs` | the `leo-prodops` module (prod-error-triage), the `leo-prodops` module (nonprod-error-triage) |
| Product analytics tool, its projects and the repo's event rules | `Analytics`, `Analytics projects`, `Tracking guidelines` | `Mixpanel`, `prod 123, non-prod 456`, `docs/TRACKING.md` | the `leo-dev-ex` module (analytics-tracking-audit) |
| Domain ownership rules a spec must respect | `Domains` | `billing owns payments; sales views live in internal web` | the `leo-product` module (pm-idea-to-prd) |
| Support inbox, its knowledge reference and ids | `Support inbox`, `Product knowledge`, `Support knowledge ids` | `Intercom`, `docs/product-model.md`, `wrapper skill` | the `leo-prodops` module (write-support-articles), the `leo-product` module (design-ui-prototype-design) |
| Status an issue gets after the base merge, and the bug-backlog project | `Status after base merge`, `Bug backlog project` | `Released Staging`, `Zero Bug Backlog` | the `leo-platform` module (ship) |
| Local quality gates | `Typecheck command`, `Related-test command` | `pnpm check`, `pnpm test` | the `leo-platform` module (ship) |
| Where infra commands run, the infra build command and the cloud region | `Infra directory`, `Infra build command`, `Cloud region` | `infra`, `sst build --stage <stage>`, `eu-central-1` | the `leo-platform` module (sst-stage-ops), the `leo-platform` module (sst-stage-ops) |
| Language of issues and product pages | `Issue language` | `Italian` | the `leo-product` module (pm-prd-to-tracker-work), the `leo-product` module (pm-idea-to-prd) |
| How to confirm a release deployed | `Release deploy checks` | `workflow deploy-prod.yml; deployment Production` | the `leo-platform` module (promote) |
| Which cloud account a task needs | `Cloud account check` | `aws sts get-caller-identity --query Account --output text` | the `leo-platform` module (preflight-checks) |
| API client that holds the endpoint requests, and the folder it keeps them in (Bruno, Hurl, Postman or plain `.http`) | `API client`, `API client path` | `Bruno`, `bruno` | the `leo-product` module (eng-serverless-backend), the `leo-dev-ex` module (fold-corpus-rules) |
| Web source directory | `Web source path` | `apps/web/src` | the `leo-qa` module (test-suite-audit) |
| E2E spec directory | `E2E spec path` | `apps/web/e2e/ui` | the `leo-qa` module (test-suite-audit) |
| Persisted data store and its read-only access | `Data store` | `DynamoDB; read-only profile in personal memory` | the `leo-platform` module (persisted-schema-migration) |
| Identity stores to cross-check users | `Identity stores` | `BetterAuth Postgres, Cognito` | the `leo-platform` module (persisted-schema-migration) |
| Window to quarantine a flaky test, where catches are logged, and the marker for critical journeys | `Flaky quarantine window`, `Test catch log`, `Critical journeys marker` | `24 hours`, `.docs/raw-sources/web/test-catch-log.md`, `@critical tag` | the `leo-qa` module (test-architecture-rules) |
| Persisted query-cache allowlist and the e2e fault helpers | `Persisted cache allowlist`, `Network fault helpers` | `query-persist-allowlist.ts`, `e2e/_fixtures/network-faults.ts` | the `leo-product` module (eng-reviewer-frontend-load-speed) |
| Check that every fetching surface has a `Loading` story | `Loading story check` | `pnpm skeleton-stories` | the `leo-product` module (eng-react-component-rules) |
| Hook components call to emit analytics events | `Tracking hook` | `useTracking()` | the `leo-dev-ex` module (analytics-tracking-audit) |
| Wiki folder, index file, raw sources, language, layout, external sources and protected paths | `Wiki directory`, `Wiki index file`, `Wiki raw sources`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths` | `.docs/wiki/`, `WIKI.md`, `.docs/raw-sources/**`, `Italian` |
| Where DDD modules live, the folder of server functions and the import alias | `Module root`, `Server functions folder`, `Import alias` | `src/lib`, `src/server`, `#/` | the `leo-product` module (eng-app-routing-rules), the `leo-product` module (eng-ddd-cqrs-backend) |
| Which coder owns which paths, extra inputs for UI-diff reviews and the deploy environments | `Routing`, `Review inputs for UI diffs`, `Environments` | `apps/web → frontend coder`, `leo-design doc and screenshots`, `dev, staging, prod` | the `leo-ctpo` module, the `leo-product` module (leo-eng-reviewer) |
| Where worktrees live (default `<repo root>/.claude/worktrees`) and what a new one needs | `Worktrees folder` | `.claude/worktrees` | the `leo-platform` module (git-flow-release), the `leo-soft-skills` module (manager-playbook) |
| Catch-all tracker project for CI, tooling and housekeeping PRs | `Housekeeping project` | `Chores` | the `leo-platform` module (ship) |
| Folder for specs and plans (gitignored, never committed) | `Plans folder` | `.docs/plans-local/` | the `leo-prodops` module (prod-error-triage), `leo-constitution-superpowers-stand-ins`, the `leo-product` module (eng-coding-principles), the `leo-dev-ex` module (repo-declutter-cleanup) |
| Lint and dead-code commands, the package manager and its directory flag | `Lint command`, `Dead-code command`, `Package manager` | `pnpm lint`, `pnpm knip` and `pnpm sherif`, `pnpm -C <dir>` | the `leo-platform` module (pr-hygiene-gate), the `leo-dev-ex` module (repo-declutter-cleanup), the `leo-prodops` module (hotfix), the `leo-product` module (eng-scaffold-backend-module) |
| Frontend source roots and the language of user-facing copy | `Frontend paths`, `Copy language` | `apps/web`, `Italian (curly ’)` | the `leo-product` module (eng-reviewer-convention-audit) |
| E2E scripts, spec folders and the isolated-units workflow | `E2E values` | `playwright.ui.config.ts, e2e/ui/` | the `leo-qa` module (test-architecture-rules), the `leo-product` module (eng-coder-spec-driven) |
| Whether CI skips draft PRs, and the host that builds and deploys | `CI skips drafts`, `Deploy host` | `yes`, `Vercel` | the `leo-qa` module (ci-failure-fixer), the `leo-platform` module (git-flow-release), the `leo-qa` module (debug-bug-fix-verification) |
| Repositories searched for leo-design references and the repo's own conventions skill | `Design repositories`, `Conventions skill` | `a list of repos`, `leo-working-with-<repo>` | the `leo-product` module (design-reviewer-critique-review), the `leo-product` module (eng-coding-principles) |
| Formatter and lint style the repo enforces | `Formatter settings` | `Biome: 2-space indent, single quotes, trailing commas; lint-staged on commit` | the `leo-product` module (eng-coder-spec-driven) |
| Team chat tool and the format of a thread title | `Team chat`, `Thread title format` | `Slack`, `🧵 <topic> e <request> @person` | the `leo-soft-skills` module (write-team-messages) |
| Where Storybook runs and the command that starts it narrowed to stories | `Storybook directory`, `Storybook start command` | `apps/web`, `STORYBOOK_STORIES_GLOB='<globs>' pnpm exec storybook dev -p <port> --no-open` | the `leo-soft-skills` module (dev-servers) |
| The dev servers, their log patterns, the env files a worktree needs and extra preflight | `Dev servers`, `Local env files`, `Dev server preflight`, `Install command` | `pnpm web (ready: Ready in)`, `apps/web/.env.local`, `docs/dev-server-preflight.md`, `pnpm install --frozen-lockfile --prefer-offline` | the `leo-soft-skills` module (dev-servers) |
| Secret storage, how a secret is set, where functions bind secrets and how reads are eager or lazy | `Secret store`, `Secret set command`, `Secret binding`, `Secret read modes` | `AWS SSM`, `gh workflow run set-secret.yml`, `bind: list in infra/stacks/api.ts`, `getSecret vs getSecretLazy` | the `leo-platform` module (sst-stage-ops) |
| Design system artifact and doc, the decision page, where UI decisions are stored and the skill that exports them | `Design system artifact`, `Design system doc`, `Decision page name`, `UI decisions folder`, `UI decision skill` | `the product leo-design system`, `DESIGN.md`, `Decided`, `.docs/decisions/ui/`, `a repo skill` | the `leo-product` module (design-ui-prototype-design) |
| Published audit artifact of the e2e corpus | `E2E audit artifact` | `an artifact URL` | the `leo-qa` module (test-suite-audit) |
| Worked-example modules for a refactor and the check that the wire contract did not change | `Refactor reference modules`, `Wire contract check` | `cash and alternatives modules (paths and PRs)`, `balanced add and remove of wire keys in the diff` | the `leo-product` module (eng-ddd-cqrs-backend) |
| Where application logs are read | `Log store` | `CloudWatch` | the `leo-qa` module (debug-bug-fix-verification) |
| Component and token reuse rules a prototype must follow | `Component reuse rules` | `a repo reference` | the `leo-product` module (design-ui-prototype-design) |
| Folder map, UI project and class-to-folder rules of the e2e corpus | `E2E audit layout` | `a repo reference` | the `leo-qa` module (test-suite-audit) |

Add a concept here when a second skill needs it; a skill that needs a key not listed adds a row in the same change.

## Policy keys
How the repo wants a behavior to run. Each has a default, so an undefined policy key never stops a skill; a repo sets one only to change it.

| Concept | Key | Values (default first) | Used by |
|---|---|---|---|
| When the root typecheck runs | `Typecheck policy` | `gates` (filtered while iterating, root `Typecheck command` at ship, pre-PR and rebase), `pre-push hook` (the agent never runs the root check), `every change` | every skill that runs a root typecheck (the `leo-product` module (eng-coder-spec-driven), the `leo-platform` module (ship), the `leo-platform` module (pr-hygiene-gate), the `leo-prodops` module (hotfix), the `leo-dev-ex` module (repo-declutter-cleanup), the `leo-platform` module (git-flow-release) and others) |
| Whether the agent waits on CI | `CI wait policy` | `advisory` (push, arm one watch, start the next task), `wait` (stop until CI is green) | the `leo-ctpo` module, the `leo-qa` module (ci-failure-fixer), the `leo-platform` module (git-flow-release) |
| Where the feature map lives | `Feature map` | `FEATURE_MAP.md` | the `leo-soft-skills` module (feature-map), the `leo-ctpo` module |
| How many subagents the Safe budget allows | `Safe agent cap` | `1`, any number | the `leo-ctpo` module |
| UI PR screenshots | `UI PR screenshot policy` | `never` (end the report with an offer), `before-after` (capture before and after at stated widths) | the `leo-ctpo` module |
| Persistence store | `Database` | `DynamoDB` | the `leo-dev-ex` module (fold-corpus-rules) |
| Infrastructure-as-code tool | `IaC tool` | `SST` | the `leo-dev-ex` module (fold-corpus-rules) |
| Unit and integration test runner | `Test runner` | `vitest` | the `leo-dev-ex` module (fold-corpus-rules) |
| Browser end-to-end test runner | `E2E test runner` | `Playwright` | the `leo-dev-ex` module (fold-corpus-rules) |
| Runtime schema library | `Schema library` | `zod` | the `leo-dev-ex` module (fold-corpus-rules) |
| Linter and formatter | `Linter` | `Biome` | the `leo-dev-ex` module (fold-corpus-rules) |
| UI framework | `UI framework` | `React` | the `leo-dev-ex` module (fold-corpus-rules) |
| Web framework | `Web framework` | `Next.js` | the `leo-dev-ex` module (fold-corpus-rules) |


## Optional keys (harness names)

Setup and the session warning do not require these. Unset, the names in `docs/raw_sources/harness-mapping.md` apply (Claude Code: `AskUserQuestion`, haiku, sonnet, opus). Set one to rename it for the harness this repo is used with; the `leo-ctpo` module agent applies it to its harness mapping.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| The tool that puts a question to the person with options | `Ask-user tool` | `AskUserQuestion` | the `leo-ctpo` module, every skill that says `ask-user` |
| Model tiers used when naming a subagent model | `Cheap model`, `Standard model`, `Strong model` | `haiku`, `sonnet`, `opus` | the `leo-ctpo` module, every skill that names `cheap`, `standard` or `strong` |
