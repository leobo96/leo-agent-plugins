# Concept table

One row per concept: what it means, the key a repo defines, an example value and the skills that read it. A skill cites the concept (the key in backticks), never a product. Protocol for an undefined key: `SKILL.md`.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| Where feature PRs land | `Base branch` | `staging` | every git flow skill |
| Receives every base merge | `Integration branch` | `dev` | `leo-branch-promotion-pr`, `leo-merge-base-to-integration`, `leo-production-hotfix` |
| Production ships from | `Release branch` | `master` | `leo-branch-promotion-pr` |
| Issue tracker and its key | `Tracker`, `Tracker key` | `Linear`, `DEV` | `leo-branch-promotion-pr`, `leo-preflight-checks` |
| Statuses only a human sets: no skill changes or proposes them | `Human-only statuses` | `Released Prod / Completed` | `leo-branch-promotion-pr`, `leo-prd-to-tracker-work`, `leo-create-tracker-issue`, `leo-preflight-checks` |
| Error-monitoring tool | `Error monitoring` | `Sentry` | `leo-branch-promotion-pr`, `leo-prod-error-triage`, `leo-ship-feature-pr`, `leo-sst-stage-ops` |
| Paths whose change triggers a backend deploy | `Backend paths` | `apps/api/**, infra/**` | `leo-branch-promotion-pr` |
| Error-monitoring org, environments and excluded projects | `Error monitoring org`, `Prod environments`, `Non-prod environments`, `Excluded projects` | `acme`, `prod, vercel-production`, `staging, dev`, `legacy-app` | `leo-prod-error-triage`, `leo-nonprod-error-triage` |
| A repo script that does the triage | `Triage script` | `node scripts/triage.mjs` | `leo-prod-error-triage`, `leo-nonprod-error-triage` |
| Product analytics tool, its projects and the repo's event rules | `Analytics`, `Analytics projects`, `Tracking guidelines` | `Mixpanel`, `prod 123, non-prod 456`, `docs/TRACKING.md` | `leo-analytics-tracking-audit` |
| Domain ownership rules a spec must respect | `Domains` | `billing owns payments; sales views live in internal web` | `leo-product-idea-to-prd` |
| Support inbox, its knowledge reference and ids | `Support inbox`, `Product knowledge`, `Support knowledge ids` | `Intercom`, `docs/product-model.md`, `wrapper skill` | `leo-write-support-articles`, `leo-ui-prototype-design` |
| Status an issue gets after the base merge, and the bug-backlog project | `Status after base merge`, `Bug backlog project` | `Released Staging`, `Zero Bug Backlog` | `leo-ship-feature-pr` |
| Local quality gates | `Typecheck command`, `Related-test command` | `pnpm check`, `pnpm test` | `leo-ship-feature-pr` |
| Where infra commands run, the infra build command and the cloud region | `Infra directory`, `Infra build command`, `Cloud region` | `infra`, `sst build --stage <stage>`, `eu-central-1` | `leo-sst-stage-ops`, `leo-sst-stage-ops` |
| Language of issues and product pages | `Issue language` | `Italian` | `leo-prd-to-tracker-work`, `leo-product-idea-to-prd` |
| How to confirm a release deployed | `Release deploy checks` | `workflow deploy-prod.yml; deployment Production` | `leo-branch-promotion-pr` |
| Which cloud account a task needs | `Cloud account check` | `aws sts get-caller-identity --query Account --output text` | `leo-preflight-checks` |
| Web source directory | `Web source path` | `apps/web/src` | `leo-test-suite-audit` |
| E2E spec directory | `E2E spec path` | `apps/web/e2e/ui` | `leo-test-suite-audit` |
| Persisted data store and its read-only access | `Data store` | `DynamoDB; read-only profile in personal memory` | `leo-persisted-schema-migration` |
| Identity stores to cross-check users | `Identity stores` | `BetterAuth Postgres, Cognito` | `leo-persisted-schema-migration` |
| Window to quarantine a flaky test, where catches are logged, and the marker for critical journeys | `Flaky quarantine window`, `Test catch log`, `Critical journeys marker` | `24 hours`, `.docs/raw-sources/web/test-catch-log.md`, `@critical tag` | `leo-test-writing-conventions` (`references/test-value.md`) |
| Persisted query-cache allowlist and the e2e fault helpers | `Persisted cache allowlist`, `Network fault helpers` | `query-persist-allowlist.ts`, `e2e/_fixtures/network-faults.ts` | `leo-frontend-load-speed` |
| Check that every fetching surface has a `Loading` story | `Loading story check` | `pnpm skeleton-stories` | `leo-react-component-rules` (`references/loading-states.md`) |
| Hook components call to emit analytics events | `Tracking hook` | `useTracking()` | `leo-analytics-tracking-audit` |
| Wiki folder, index file, raw sources, language, layout, external sources and protected paths | `Wiki directory`, `Wiki index file`, `Wiki raw sources`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths` | `.docs/wiki/`, `WIKI.md`, `.docs/raw-sources/**`, `Italian` | `leo-curate-knowledge-wiki` |
| Where DDD modules live, the folder of server functions and the import alias | `Module root`, `Server functions folder`, `Import alias` | `src/lib`, `src/server`, `#/` | `leo-app-routing-rules`, `leo-ddd-cqrs-backend` |
| Which coder owns which paths, extra inputs for UI-diff reviews and the deploy environments | `Routing`, `Review inputs for UI diffs`, `Environments` | `apps/web → frontend coder`, `design doc and screenshots`, `dev, staging, prod` | `leo-orchestrator`, `leo-reviewer` |
| Where worktrees live (default `<repo root>/.claude/worktrees`) and what a new one needs | `Worktrees folder` | `.claude/worktrees` | `leo-git-flow-release`, `leo-orchestrator-playbook-steps` |
| Catch-all tracker project for CI, tooling and housekeeping PRs | `Housekeeping project` | `Chores` | `leo-ship-feature-pr` |
| Folder for specs and plans (gitignored, never committed) | `Plans folder` | `.docs/plans-local/` | `leo-prod-error-triage`, `leo-superpowers-stand-ins`, `leo-coding-principles`, `leo-repo-declutter-cleanup` |
| Lint and dead-code commands, the package manager and its directory flag | `Lint command`, `Dead-code command`, `Package manager` | `pnpm lint`, `pnpm knip` and `pnpm sherif`, `pnpm -C <dir>` | `leo-pr-hygiene-gate`, `leo-repo-declutter-cleanup`, `leo-production-hotfix`, `leo-scaffold-backend-module` |
| Frontend source roots and the language of user-facing copy | `Frontend paths`, `Copy language` | `apps/web`, `Italian (curly ’)` | `leo-convention-audit` |
| E2E scripts, spec folders and the isolated-units workflow | `E2E values` | `playwright.ui.config.ts, e2e/ui/` | `leo-test-writing-conventions`, `leo-coder-spec-driven` |
| Whether CI skips draft PRs, and the host that builds and deploys | `CI skips drafts`, `Deploy host` | `yes`, `Vercel` | `leo-ci-failure-fixer`, `leo-git-flow-release`, `leo-debug-bug-fix-verification` |
| Repositories searched for design references and the repo's own conventions skill | `Design repositories`, `Conventions skill` | `a list of repos`, `leo-working-with-<repo>` | `leo-design-critique-review`, `leo-coding-principles` |
| Formatter and lint style the repo enforces | `Formatter settings` | `Biome: 2-space indent, single quotes, trailing commas; lint-staged on commit` | `leo-coder-spec-driven` |
| Team chat tool and the format of a thread title | `Team chat`, `Thread title format` | `Slack`, `🧵 <topic> e <request> @person` | `leo-write-team-messages` |
| Where Storybook runs and the command that starts it narrowed to stories | `Storybook directory`, `Storybook start command` | `apps/web`, `STORYBOOK_STORIES_GLOB='<globs>' pnpm exec storybook dev -p <port> --no-open` | `leo-start-dev-servers` |
| The dev servers, their log patterns, the env files a worktree needs and extra preflight | `Dev servers`, `Local env files`, `Dev server preflight`, `Install command` | `pnpm web (ready: Ready in)`, `apps/web/.env.local`, `docs/dev-server-preflight.md`, `pnpm install --frozen-lockfile --prefer-offline` | `leo-start-dev-servers` |
| Secret storage, how a secret is set, where functions bind secrets and how reads are eager or lazy | `Secret store`, `Secret set command`, `Secret binding`, `Secret read modes` | `AWS SSM`, `gh workflow run set-secret.yml`, `bind: list in infra/stacks/api.ts`, `getSecret vs getSecretLazy` | `leo-sst-stage-ops` |
| Design system artifact and doc, the decision page, where UI decisions are stored and the skill that exports them | `Design system artifact`, `Design system doc`, `Decision page name`, `UI decisions folder`, `UI decision skill` | `the product design system`, `DESIGN.md`, `Decided`, `.docs/decisions/ui/`, `a repo skill` | `leo-ui-prototype-design` |
| Published audit artifact of the e2e corpus | `E2E audit artifact` | `an artifact URL` | `leo-test-suite-audit` |
| Worked-example modules for a refactor and the check that the wire contract did not change | `Refactor reference modules`, `Wire contract check` | `cash and alternatives modules (paths and PRs)`, `balanced add and remove of wire keys in the diff` | `leo-ddd-cqrs-backend` |
| Where application logs are read | `Log store` | `CloudWatch` | `leo-debug-bug-fix-verification` |
| Component and token reuse rules a prototype must follow | `Component reuse rules` | `a repo reference` | `leo-ui-prototype-design` |
| Folder map, UI project and class-to-folder rules of the e2e corpus | `E2E audit layout` | `a repo reference` | `leo-test-suite-audit` |

Add a concept here when a second skill needs it; a skill that needs a key not listed adds a row in the same change.

## Policy keys
How the repo wants a behavior to run. Each has a default, so an undefined policy key never stops a skill; a repo sets one only to change it.

| Concept | Key | Values (default first) | Used by |
|---|---|---|---|
| When the root typecheck runs | `Typecheck policy` | `gates` (filtered while iterating, root `Typecheck command` at ship, pre-PR and rebase), `pre-push hook` (the agent never runs the root check), `every change` | every skill that runs a root typecheck (`leo-coder-spec-driven`, `leo-ship-feature-pr`, `leo-pr-hygiene-gate`, `leo-production-hotfix`, `leo-repo-declutter-cleanup`, `leo-git-flow-release` and others) |
| Whether the agent waits on CI | `CI wait policy` | `advisory` (push, arm one watch, start the next task), `wait` (stop until CI is green) | `leo-orchestrator`, `leo-ci-failure-fixer`, `leo-git-flow-release` |
| How many subagents the Safe budget allows | `Safe agent cap` | `1`, any number | `leo-orchestrator` |
| UI PR screenshots | `UI PR screenshot policy` | `never` (end the report with an offer), `before-after` (capture before and after at stated widths) | `leo-orchestrator` |

