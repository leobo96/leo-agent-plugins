# Concept table

One row per concept: what it means, the key a repo defines, an example value and the skills that read it. A skill cites the concept (the key in backticks), never a product. Protocol for an undefined key: `SKILL.md`.

| Concept | Key | Example value | Used by |
|---|---|---|---|
| Where feature PRs land | `Base branch` | `staging` | every git flow skill |
| Receives every base merge | `Integration branch` | `dev` | `leo-branch-promotion-pr`, `leo-platform-backport`, `leo-product-operate-hotfix` |
| Production ships from | `Release branch` | `master` | `leo-branch-promotion-pr` |
| Issue tracker and its key | `Tracker`, `Tracker key` | `Linear`, `DEV` | `leo-branch-promotion-pr`, `leo-product-eng-preflight-checks` |
| Statuses only a human sets: no skill changes or proposes them | `Human-only statuses` | `Released Prod / Completed` | `leo-branch-promotion-pr`, `leo-product-pm-prd-to-tracker-work`, `leo-product-pm-create-tracker-issue`, `leo-product-eng-preflight-checks` |
| Error-monitoring tool | `Error monitoring` | `Sentry` | `leo-branch-promotion-pr`, `leo-product-operate-prod-error-triage`, `leo-platform-ship`, `leo-platform-sst-stage-ops` |
| Paths whose change triggers a backend deploy | `Backend paths` | `apps/api/**, infra/**` | `leo-branch-promotion-pr` |
| Error-monitoring org, environments and excluded projects | `Error monitoring org`, `Prod environments`, `Non-prod environments`, `Excluded projects` | `acme`, `prod, vercel-production`, `staging, dev`, `legacy-app` | `leo-product-operate-prod-error-triage`, `leo-product-operate-nonprod-error-triage` |
| A repo script that does the triage | `Triage script` | `node scripts/triage.mjs` | `leo-product-operate-prod-error-triage`, `leo-product-operate-nonprod-error-triage` |
| Product analytics tool, its projects and the repo's event rules | `Analytics`, `Analytics projects`, `Tracking guidelines` | `Mixpanel`, `prod 123, non-prod 456`, `docs/TRACKING.md` | `leo-product-operate-analytics-tracking-audit` |
| Domain ownership rules a spec must respect | `Domains` | `billing owns payments; sales views live in internal web` | `leo-product-pm-idea-to-prd` |
| Support inbox, its knowledge reference and ids | `Support inbox`, `Product knowledge`, `Support knowledge ids` | `Intercom`, `docs/product-model.md`, `wrapper skill` | `leo-product-operate-write-support-articles`, `leo-product-design-ui-prototype-design` |
| Status an issue gets after the base merge, and the bug-backlog project | `Status after base merge`, `Bug backlog project` | `Released Staging`, `Zero Bug Backlog` | `leo-platform-ship` |
| Local quality gates | `Typecheck command`, `Related-test command` | `pnpm check`, `pnpm test` | `leo-platform-ship` |
| Where infra commands run, the infra build command and the cloud region | `Infra directory`, `Infra build command`, `Cloud region` | `infra`, `sst build --stage <stage>`, `eu-central-1` | `leo-platform-sst-stage-ops`, `leo-platform-sst-stage-ops` |
| Language of issues and product pages | `Issue language` | `Italian` | `leo-product-pm-prd-to-tracker-work`, `leo-product-pm-idea-to-prd` |
| How to confirm a release deployed | `Release deploy checks` | `workflow deploy-prod.yml; deployment Production` | `leo-branch-promotion-pr` |
| Which cloud account a task needs | `Cloud account check` | `aws sts get-caller-identity --query Account --output text` | `leo-product-eng-preflight-checks` |
| Web source directory | `Web source path` | `apps/web/src` | `leo-product-qa-test-suite-audit` |
| E2E spec directory | `E2E spec path` | `apps/web/e2e/ui` | `leo-product-qa-test-suite-audit` |
| Persisted data store and its read-only access | `Data store` | `DynamoDB; read-only profile in personal memory` | `leo-platform-persisted-schema-migration` |
| Identity stores to cross-check users | `Identity stores` | `BetterAuth Postgres, Cognito` | `leo-platform-persisted-schema-migration` |
| Window to quarantine a flaky test, where catches are logged, and the marker for critical journeys | `Flaky quarantine window`, `Test catch log`, `Critical journeys marker` | `24 hours`, `.docs/raw-sources/web/test-catch-log.md`, `@critical tag` | `leo-product-qa-test-architecture-rules` (`references/test-value.md`) |
| Persisted query-cache allowlist and the e2e fault helpers | `Persisted cache allowlist`, `Network fault helpers` | `query-persist-allowlist.ts`, `e2e/_fixtures/network-faults.ts` | `leo-product-eng-reviewer-frontend-load-speed` |
| Check that every fetching surface has a `Loading` story | `Loading story check` | `pnpm skeleton-stories` | `leo-product-eng-react-component-rules` (`references/loading-states.md`) |
| Hook components call to emit analytics events | `Tracking hook` | `useTracking()` | `leo-product-operate-analytics-tracking-audit` |
| Wiki folder, index file, raw sources, language, layout, external sources and protected paths | `Wiki directory`, `Wiki index file`, `Wiki raw sources`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths` | `.docs/wiki/`, `WIKI.md`, `.docs/raw-sources/**`, `Italian` |
| Where DDD modules live, the folder of server functions and the import alias | `Module root`, `Server functions folder`, `Import alias` | `src/lib`, `src/server`, `#/` | `leo-product-eng-app-routing-rules`, `leo-product-eng-ddd-cqrs-backend` |
| Which coder owns which paths, extra inputs for UI-diff reviews and the deploy environments | `Routing`, `Review inputs for UI diffs`, `Environments` | `apps/web → frontend coder`, `design doc and screenshots`, `dev, staging, prod` | `leo-tech-lead`, `leo-reviewer` |
| Where worktrees live (default `<repo root>/.claude/worktrees`) and what a new one needs | `Worktrees folder` | `.claude/worktrees` | `leo-platform-git-flow-release`, `leo-tech-lead-orchestrator-playbook-steps` |
| Catch-all tracker project for CI, tooling and housekeeping PRs | `Housekeeping project` | `Chores` | `leo-platform-ship` |
| Folder for specs and plans (gitignored, never committed) | `Plans folder` | `.docs/plans-local/` | `leo-product-operate-prod-error-triage`, `leo-platform-self-superpowers-stand-ins`, `leo-product-eng-coding-principles`, `leo-dev-ex-repo-declutter-cleanup` |
| Lint and dead-code commands, the package manager and its directory flag | `Lint command`, `Dead-code command`, `Package manager` | `pnpm lint`, `pnpm knip` and `pnpm sherif`, `pnpm -C <dir>` | `leo-product-eng-pr-hygiene-gate`, `leo-dev-ex-repo-declutter-cleanup`, `leo-product-operate-hotfix`, `leo-product-eng-scaffold-backend-module` |
| Frontend source roots and the language of user-facing copy | `Frontend paths`, `Copy language` | `apps/web`, `Italian (curly ’)` | `leo-product-eng-reviewer-convention-audit` |
| E2E scripts, spec folders and the isolated-units workflow | `E2E values` | `playwright.ui.config.ts, e2e/ui/` | `leo-product-qa-test-architecture-rules`, `leo-product-eng-coder-spec-driven` |
| Whether CI skips draft PRs, and the host that builds and deploys | `CI skips drafts`, `Deploy host` | `yes`, `Vercel` | `leo-product-eng-ci-failure-fixer`, `leo-platform-git-flow-release`, `leo-product-qa-debug-bug-fix-verification` |
| Repositories searched for design references and the repo's own conventions skill | `Design repositories`, `Conventions skill` | `a list of repos`, `leo-working-with-<repo>` | `leo-product-design-reviewer-critique-review`, `leo-product-eng-coding-principles` |
| Formatter and lint style the repo enforces | `Formatter settings` | `Biome: 2-space indent, single quotes, trailing commas; lint-staged on commit` | `leo-product-eng-coder-spec-driven` |
| Team chat tool and the format of a thread title | `Team chat`, `Thread title format` | `Slack`, `🧵 <topic> e <request> @person` | `leo-write-team-messages` |
| Where Storybook runs and the command that starts it narrowed to stories | `Storybook directory`, `Storybook start command` | `apps/web`, `STORYBOOK_STORIES_GLOB='<globs>' pnpm exec storybook dev -p <port> --no-open` | `leo-start-dev-servers` |
| The dev servers, their log patterns, the env files a worktree needs and extra preflight | `Dev servers`, `Local env files`, `Dev server preflight`, `Install command` | `pnpm web (ready: Ready in)`, `apps/web/.env.local`, `docs/dev-server-preflight.md`, `pnpm install --frozen-lockfile --prefer-offline` | `leo-start-dev-servers` |
| Secret storage, how a secret is set, where functions bind secrets and how reads are eager or lazy | `Secret store`, `Secret set command`, `Secret binding`, `Secret read modes` | `AWS SSM`, `gh workflow run set-secret.yml`, `bind: list in infra/stacks/api.ts`, `getSecret vs getSecretLazy` | `leo-platform-sst-stage-ops` |
| Design system artifact and doc, the decision page, where UI decisions are stored and the skill that exports them | `Design system artifact`, `Design system doc`, `Decision page name`, `UI decisions folder`, `UI decision skill` | `the product design system`, `DESIGN.md`, `Decided`, `.docs/decisions/ui/`, `a repo skill` | `leo-product-design-ui-prototype-design` |
| Published audit artifact of the e2e corpus | `E2E audit artifact` | `an artifact URL` | `leo-product-qa-test-suite-audit` |
| Worked-example modules for a refactor and the check that the wire contract did not change | `Refactor reference modules`, `Wire contract check` | `cash and alternatives modules (paths and PRs)`, `balanced add and remove of wire keys in the diff` | `leo-product-eng-ddd-cqrs-backend` |
| Where application logs are read | `Log store` | `CloudWatch` | `leo-product-qa-debug-bug-fix-verification` |
| Component and token reuse rules a prototype must follow | `Component reuse rules` | `a repo reference` | `leo-product-design-ui-prototype-design` |
| Folder map, UI project and class-to-folder rules of the e2e corpus | `E2E audit layout` | `a repo reference` | `leo-product-qa-test-suite-audit` |

Add a concept here when a second skill needs it; a skill that needs a key not listed adds a row in the same change.

## Policy keys
How the repo wants a behavior to run. Each has a default, so an undefined policy key never stops a skill; a repo sets one only to change it.

| Concept | Key | Values (default first) | Used by |
|---|---|---|---|
| When the root typecheck runs | `Typecheck policy` | `gates` (filtered while iterating, root `Typecheck command` at ship, pre-PR and rebase), `pre-push hook` (the agent never runs the root check), `every change` | every skill that runs a root typecheck (`leo-product-eng-coder-spec-driven`, `leo-platform-ship`, `leo-product-eng-pr-hygiene-gate`, `leo-product-operate-hotfix`, `leo-dev-ex-repo-declutter-cleanup`, `leo-platform-git-flow-release` and others) |
| Whether the agent waits on CI | `CI wait policy` | `advisory` (push, arm one watch, start the next task), `wait` (stop until CI is green) | `leo-tech-lead`, `leo-product-eng-ci-failure-fixer`, `leo-platform-git-flow-release` |
| How many subagents the Safe budget allows | `Safe agent cap` | `1`, any number | `leo-tech-lead` |
| UI PR screenshots | `UI PR screenshot policy` | `never` (end the report with an offer), `before-after` (capture before and after at stated widths) | `leo-tech-lead` |

