# Concept table

One row per concept: what it means, the key a repo defines, an example value and the skills that read it. A skill cites the concept (the key in backticks), never a product. Protocol for an undefined key: `SKILL.md`.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| Where feature PRs land | `Base branch` | `staging` | every git flow skill |
| Receives every base merge | `Integration branch` | `dev` | the `promote` dependency, the `backport` dependency, the `hotfix` dependency |
| Production ships from | `Release branch` | `master` | the `promote` dependency |
| Issue tracker and its key | `Tracker`, `Tracker key` | `Linear`, `DEV` | the `promote` dependency, the `preflight-checks` dependency |
| Statuses only a human sets: no skill changes or proposes them | `Human-only statuses` | `Released Prod / Completed` | the `promote` dependency, the `pm-prd-to-tracker-work` dependency, the `pm-create-tracker-issue` dependency, the `preflight-checks` dependency |
| Error-monitoring tool | `Error monitoring` | `Sentry` | the `promote` dependency, the `prod-error-triage` dependency, the `ship` dependency, the `sst-stage-ops` dependency |
| Paths whose change triggers a backend deploy | `Backend paths` | `apps/api/**, infra/**` | the `promote` dependency |
| Error-monitoring org, environments and excluded projects | `Error monitoring org`, `Prod environments`, `Non-prod environments`, `Excluded projects` | `acme`, `prod, vercel-production`, `staging, dev`, `legacy-app` | the `prod-error-triage` dependency, the `nonprod-error-triage` dependency |
| A repo script that does the triage | `Triage script` | `node scripts/triage.mjs` | the `prod-error-triage` dependency, the `nonprod-error-triage` dependency |
| Product analytics tool, its projects and the repo's event rules | `Analytics`, `Analytics projects`, `Tracking guidelines` | `Mixpanel`, `prod 123, non-prod 456`, `docs/TRACKING.md` | the `analytics-tracking-audit` dependency |
| Domain ownership rules a spec must respect | `Domains` | `billing owns payments; sales views live in internal web` | the `pm-idea-to-prd` dependency |
| Support inbox, its knowledge reference and ids | `Support inbox`, `Product knowledge`, `Support knowledge ids` | `Intercom`, `docs/product-model.md`, `wrapper skill` | the `write-support-articles` dependency, the `design-ui-prototype-design` dependency |
| Status an issue gets after the base merge, and the bug-backlog project | `Status after base merge`, `Bug backlog project` | `Released Staging`, `Zero Bug Backlog` | the `ship` dependency |
| Local quality gates | `Typecheck command`, `Related-test command` | `pnpm check`, `pnpm test` | the `ship` dependency |
| Where infra commands run, the infra build command and the cloud region | `Infra directory`, `Infra build command`, `Cloud region` | `infra`, `sst build --stage <stage>`, `eu-central-1` | the `sst-stage-ops` dependency, the `sst-stage-ops` dependency |
| Language of issues and product pages | `Issue language` | `Italian` | the `pm-prd-to-tracker-work` dependency, the `pm-idea-to-prd` dependency |
| How to confirm a release deployed | `Release deploy checks` | `workflow deploy-prod.yml; deployment Production` | the `promote` dependency |
| Which cloud account a task needs | `Cloud account check` | `aws sts get-caller-identity --query Account --output text` | the `preflight-checks` dependency |
| API client that holds the endpoint requests, and the folder it keeps them in (Bruno, Hurl, Postman or plain `.http`) | `API client`, `API client path` | `Bruno`, `bruno` | the `eng-serverless-backend` dependency, the `fold-corpus-rules` dependency |
| Web source directory | `Web source path` | `apps/web/src` | the `test-suite-audit` dependency |
| E2E spec directory | `E2E spec path` | `apps/web/e2e/ui` | the `test-suite-audit` dependency |
| Persisted data store and its read-only access | `Data store` | `DynamoDB; read-only profile in personal memory` | the `persisted-schema-migration` dependency |
| Identity stores to cross-check users | `Identity stores` | `BetterAuth Postgres, Cognito` | the `persisted-schema-migration` dependency |
| Window to quarantine a flaky test, where catches are logged, and the marker for critical journeys | `Flaky quarantine window`, `Test catch log`, `Critical journeys marker` | `24 hours`, `.docs/raw-sources/web/test-catch-log.md`, `@critical tag` | the `test-architecture-rules` dependency |
| Persisted query-cache allowlist and the e2e fault helpers | `Persisted cache allowlist`, `Network fault helpers` | `query-persist-allowlist.ts`, `e2e/_fixtures/network-faults.ts` | the `eng-reviewer-frontend-load-speed` dependency |
| Check that every fetching surface has a `Loading` story | `Loading story check` | `pnpm skeleton-stories` | the `eng-react-component-rules` dependency |
| Hook components call to emit analytics events | `Tracking hook` | `useTracking()` | the `analytics-tracking-audit` dependency |
| Wiki folder, index file, raw sources, language, layout, external sources and protected paths | `Wiki directory`, `Wiki index file`, `Wiki raw sources`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths` | `.docs/wiki/`, `WIKI.md`, `.docs/raw-sources/**`, `Italian` |
| Where DDD modules live, the folder of server functions and the import alias | `Module root`, `Server functions folder`, `Import alias` | `src/lib`, `src/server`, `#/` | the `eng-app-routing-rules` dependency, the `eng-ddd-cqrs-backend` dependency |
| Which coder owns which paths, extra inputs for UI-diff reviews and the deploy environments | `Routing`, `Review inputs for UI diffs`, `Environments` | `apps/web → frontend coder`, `leo-design doc and screenshots`, `dev, staging, prod` | the `ctpo` dependency, the `eng-reviewer` dependency |
| Where worktrees live (default `<repo root>/.claude/worktrees`) and what a new one needs | `Worktrees folder` | `.claude/worktrees` | the `git-flow-release` dependency, the `manager-playbook` dependency |
| Catch-all tracker project for CI, tooling and housekeeping PRs | `Housekeeping project` | `Chores` | the `ship` dependency |
| Folder for specs and plans (gitignored, never committed) | `Plans folder` | `.docs/plans-local/` | the `prod-error-triage` dependency, `leo-constitution-superpowers-stand-ins`, the `eng-coding-principles` dependency, the `repo-declutter-cleanup` dependency |
| Lint and dead-code commands, the package manager and its directory flag | `Lint command`, `Dead-code command`, `Package manager` | `pnpm lint`, `pnpm knip` and `pnpm sherif`, `pnpm -C <dir>` | the `pr-hygiene-gate` dependency, the `repo-declutter-cleanup` dependency, the `hotfix` dependency, the `eng-scaffold-backend-module` dependency |
| Frontend source roots and the language of user-facing copy | `Frontend paths`, `Copy language` | `apps/web`, `Italian (curly ’)` | the `eng-reviewer-convention-audit` dependency |
| E2E scripts, spec folders and the isolated-units workflow | `E2E values` | `playwright.ui.config.ts, e2e/ui/` | the `test-architecture-rules` dependency, the `eng-coder-spec-driven` dependency |
| Whether CI skips draft PRs, and the host that builds and deploys | `CI skips drafts`, `Deploy host` | `yes`, `Vercel` | the `ci-failure-fixer` dependency, the `git-flow-release` dependency, the `debug-bug-fix-verification` dependency |
| Repositories searched for leo-design references and the repo's own conventions skill | `Design repositories`, `Conventions skill` | `a list of repos`, `leo-working-with-<repo>` | the `design-reviewer-critique-review` dependency, the `eng-coding-principles` dependency |
| Formatter and lint style the repo enforces | `Formatter settings` | `Biome: 2-space indent, single quotes, trailing commas; lint-staged on commit` | the `eng-coder-spec-driven` dependency |
| Team chat tool and the format of a thread title | `Team chat`, `Thread title format` | `Slack`, `🧵 <topic> e <request> @person` | the `write-team-messages` dependency |
| Where Storybook runs and the command that starts it narrowed to stories | `Storybook directory`, `Storybook start command` | `apps/web`, `STORYBOOK_STORIES_GLOB='<globs>' pnpm exec storybook dev -p <port> --no-open` | the `dev-servers` dependency |
| The dev servers, their log patterns, the env files a worktree needs and extra preflight | `Dev servers`, `Local env files`, `Dev server preflight`, `Install command` | `pnpm web (ready: Ready in)`, `apps/web/.env.local`, `docs/dev-server-preflight.md`, `pnpm install --frozen-lockfile --prefer-offline` | the `dev-servers` dependency |
| Secret storage, how a secret is set, where functions bind secrets and how reads are eager or lazy | `Secret store`, `Secret set command`, `Secret binding`, `Secret read modes` | `AWS SSM`, `gh workflow run set-secret.yml`, `bind: list in infra/stacks/api.ts`, `getSecret vs getSecretLazy` | the `sst-stage-ops` dependency |
| Design system artifact and doc, the decision page, where UI decisions are stored and the skill that exports them | `Design system artifact`, `Design system doc`, `Decision page name`, `UI decisions folder`, `UI decision skill` | `the product leo-design system`, `DESIGN.md`, `Decided`, `.docs/decisions/ui/`, `a repo skill` | the `design-ui-prototype-design` dependency |
| Published audit artifact of the e2e corpus | `E2E audit artifact` | `an artifact URL` | the `test-suite-audit` dependency |
| Worked-example modules for a refactor and the check that the wire contract did not change | `Refactor reference modules`, `Wire contract check` | `cash and alternatives modules (paths and PRs)`, `balanced add and remove of wire keys in the diff` | the `eng-ddd-cqrs-backend` dependency |
| Where application logs are read | `Log store` | `CloudWatch` | the `debug-bug-fix-verification` dependency |
| Component and token reuse rules a prototype must follow | `Component reuse rules` | `a repo reference` | the `design-ui-prototype-design` dependency |
| Folder map, UI project and class-to-folder rules of the e2e corpus | `E2E audit layout` | `a repo reference` | the `test-suite-audit` dependency |

Add a concept here when a second skill needs it; a skill that needs a key not listed adds a row in the same change.

## Policy keys
How the repo wants a behavior to run. Each has a default, so an undefined policy key never stops a skill; a repo sets one only to change it.

| Concept | Key | Values (default first) | Used by |
|---|---|---|---|
| When the root typecheck runs | `Typecheck policy` | `gates` (filtered while iterating, root `Typecheck command` at ship, pre-PR and rebase), `pre-push hook` (the agent never runs the root check), `every change` | every skill that runs a root typecheck (the `eng-coder-spec-driven` dependency, the `ship` dependency, the `pr-hygiene-gate` dependency, the `hotfix` dependency, the `repo-declutter-cleanup` dependency, the `git-flow-release` dependency and others) |
| Whether the agent waits on CI | `CI wait policy` | `advisory` (push, arm one watch, start the next task), `wait` (stop until CI is green) | the `ctpo` dependency, the `ci-failure-fixer` dependency, the `git-flow-release` dependency |
| Where the feature map lives | `Feature map` | `FEATURE_MAP.md` | the `feature-map` dependency, the `ctpo` dependency |
| How many subagents the Safe budget allows | `Safe agent cap` | `1`, any number | the `ctpo` dependency |
| UI PR screenshots | `UI PR screenshot policy` | `never` (end the report with an offer), `before-after` (capture before and after at stated widths) | the `ctpo` dependency |
| Persistence store | `Database` | `DynamoDB` | the `fold-corpus-rules` dependency |
| Infrastructure-as-code tool | `IaC tool` | `SST` | the `fold-corpus-rules` dependency |
| Unit and integration test runner | `Test runner` | `vitest` | the `fold-corpus-rules` dependency |
| Browser end-to-end test runner | `E2E test runner` | `Playwright` | the `fold-corpus-rules` dependency |
| Runtime schema library | `Schema library` | `zod` | the `fold-corpus-rules` dependency |
| Linter and formatter | `Linter` | `Biome` | the `fold-corpus-rules` dependency |
| UI framework | `UI framework` | `React` | the `fold-corpus-rules` dependency |
| Web framework | `Web framework` | `Next.js` | the `fold-corpus-rules` dependency |


## Optional keys (harness names)

Setup and the session warning do not require these. Unset, the names in `docs/raw_sources/harness-mapping.md` apply (Claude Code: `AskUserQuestion`, haiku, sonnet, opus). Set one to rename it for the harness this repo is used with; the `ctpo` dependency agent applies it to its harness mapping.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| The tool that puts a question to the person with options | `Ask-user tool` | `AskUserQuestion` | the `ctpo` dependency, every skill that says `ask-user` |
| Model tiers used when naming a subagent model | `Cheap model`, `Standard model`, `Strong model` | `haiku`, `sonnet`, `opus` | the `ctpo` dependency, every skill that names `cheap`, `standard` or `strong` |
