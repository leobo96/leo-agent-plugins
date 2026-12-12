# Skills by intent

Find a skill by what you want to do, not by which plugin owns it. For the skill → plugin → role
mapping see [skills.md](skills.md) (organised by owner). Names below are the current names; the
plugin is the part after `leo-` (`leo-qa-sign-off` lives in `leo-qa`).

Status: draft index, written 2026-12-10 from skill names, descriptions and a read of the suspects
listed under "Naming issues resolved". Regenerate it when skills are added, renamed or moved.

## Plan and specify (PM)

| I want to... | Skill |
|---|---|
| Turn a product or marketing idea into a PRD | `leo-product-pm-idea-to-prd` |
| Initialise a project's PRODUCT.md context layer | `leo-product-pm-init-product-context` |
| Turn a PRD into tracker work | `leo-product-pm-prd-to-tracker-work` |
| Write one tracker issue (engineer view, then agent context) | `leo-product-pm-create-tracker-issue` |
| Plan product-led growth for a feature | `leo-product-pm-plg` |
| Decide email strategy before building templates | `leo-product-pm-email-practices` |
| Review a PRD (checks, P0 to P3) | `leo-product-pm-reviewer` |

## Design

| I want to... | Skill |
|---|---|
| Spec a canvas component before implementing | `leo-product-design-canvas-spec` |
| Design an interaction flow or user journey | `leo-product-design-user-journey-flow-design` |
| Prototype a page from notes or requirements | `leo-product-design-ui-prototype-design` |
| Review or critique a screen, flow or prototype | `leo-product-design-reviewer-critique-review` |
| Design a landing, pricing, docs, blog or portfolio page | `leo-visual-web-design-rules` |
| Design or restyle a slide deck or presentation | `leo-visual-slide-design-rules` |
| Review or critique a landing page, slide deck, or the visual layer of an app screen | `leo-visual-reviewer-critique-review` |
| Initialise a project's DESIGN.md from its real tokens | `leo-visual-init-design-context` |
| Check design rules: UX, visuals, colour, type, motion, copy | `leo-product-design-ux-rules`, `leo-visual-foundations-rules`, `leo-visual-color-rules`, `leo-visual-typography-rules`, `leo-product-design-ui-motion-rules`, `leo-product-design-ui-copy-rules` |

## Build (engineering)

| I want to... | Skill |
|---|---|
| Implement code as a coder subagent | `leo-product-eng-coder-spec-driven` |
| Decide layers and abstractions | `leo-product-eng-coding-principles` |
| Backend: DDD/CQRS modules, scaffolding, Lambda/SST | `leo-product-eng-ddd-cqrs-backend`, `-scaffold-backend-module`, `-serverless-backend` |
| Frontend: components, API layer, routing, speed | `leo-product-eng-react-component-rules`, `-frontend-api-layer`, `-app-routing-rules`, `-frontend-craft-rules` |
| Language and schema rules | `leo-product-eng-typescript-rules`, `-zod-schema-rules` |
| Stories and i18n glossary | `leo-product-eng-storybook-rules` |
| Auth, email, untrusted input | `leo-product-eng-auth`, `-email`, `-security-rules` |
| Extract components or design tokens from an app | `leo-product-eng-extract-components` |

## Verify and review

| I want to... | Skill |
|---|---|
| Audit a diff against the repo conventions | `leo-product-eng-reviewer-convention-audit` |
| Review frontend perceived speed | `leo-product-eng-reviewer-frontend-load-speed` |
| Fix or investigate a bug or failing test | `leo-qa-debug-bug-fix-verification` |
| Fix failing CI | `leo-qa-ci-failure-fixer` |
| Write or restructure tests | `leo-qa-test-architecture-rules` |
| Audit or speed up a test suite | `leo-qa-test-suite-audit` |
| Walk a purchase, sign-up or invite journey | `leo-qa-journey-walk` |
| Sweep a web app before launch (UX lens) | `leo-qa-pre-launch-sweep` |
| Sweep a release before launch (security lens) | `leo-security-pre-launch-sweep` |
| Sign off before shipping | `leo-qa-sign-off`, then `leo-security-sign-off` for security-relevant changes |

## Ship and release

Rough order: preflight, then PR hygiene, then ship, with merge-gate and promote around it.

| I want to... | Skill |
|---|---|
| Start a ticket or open a branch | `leo-platform-preflight-checks` |
| Commit, branch, rebase, open or merge a PR | `leo-platform-git-flow-release` |
| Run the pre-PR hygiene gate | `leo-platform-pr-hygiene-gate` |
| Get an auto-merge / ask / stop verdict | `leo-platform-merge-gate` |
| Ship a PR (open, gate, merge, clean up) | `leo-platform-ship` |
| Open or update a promotion PR | `leo-platform-promote` |
| Back-port the base branch into integration | `leo-platform-backport` |
| Rebase a conflicting PR onto a new target | `leo-platform-retarget-branch` |
| Change a persisted row shape | `leo-platform-persisted-schema-migration` |
| Remove a CloudFormation export, SST stage ops | `leo-platform-sst-stage-ops` |
| Wire a new satellite app to the main app | `leo-platform-satellite-app-linking` |
| Send a fix straight to production | `leo-platform-hotfix` |

## Operate and support

| I want to... | Skill |
|---|---|
| Triage errors, inbox and CI in one pass | `leo-prod-ops-triage-inbox` |
| Triage prod or non-prod errors | `leo-prod-ops-prod-error-triage`, `leo-prod-ops-nonprod-error-triage` |
| Triage Dependabot PRs | `leo-prod-ops-triage-dependabot` |
| Triage comments on my PRs | `leo-prod-ops-triage-pr-comments` |
| Write support-center articles | `leo-prod-ops-write-support-articles` |

## Communicate and hand over

| I want to... | Skill |
|---|---|
| Hand work to a human teammate | `leo-comms-handoff` |
| See where things stand / progress bar | `leo-shared-whats-next` |
| Draft a team message or transactional email | `leo-comms-write-team-messages` |
| Make a slide deck artifact | `leo-comms-create-slides-artifact` |
| Start dev servers or Storybook | `leo-shared-dev-servers` |
| Use the repo feature map | `leo-shared-feature-map` |
| Compare product and platform engineer roles | `leo-shared-engineer-roles` |

## Docs and wiki

`leo-librarian-docs-governance` (every produced doc saved as a source of truth), `leo-librarian-curate-wiki`.

## Maintain the skills system itself (DevEx)

| I want to... | Skill |
|---|---|
| Add a rule to a skill | `leo-dev-ex-add-skills-to-organization` |
| Place a new skill in a plugin and role | `leo-dev-ex-add-skills-to-organization` |
| Fold a corpus of rules into skills | `leo-dev-ex-add-skills-to-organization` |
| Extract knowledge from an external package | `leo-dev-ex-add-skills-to-organization` |
| Cut text without losing facts | `leo-dev-ex-cut-text` |
| Split a skill's policy from its execution | `leo-dev-ex-skill-policy-exec-refactor` |
| Convert a command to a skill alias | `leo-dev-ex-command-to-skill-alias` |
| Find rules a lint or hook could enforce | `leo-dev-ex-find-enforcement-opportunities` |
| Audit session prompts for silent defaults | `leo-dev-ex-session-prompt-audit` |
| Audit monorepo health or repo clutter | `leo-dev-ex-monorepo-health-check`, `leo-dev-ex-repo-declutter-cleanup` |
| Audit product analytics tracking | `leo-dev-ex-analytics-tracking-audit` |

## Orchestration and plumbing (rarely invoked by a human)

- Routing and ownership: `leo-ctpo-assign-issue`, `leo-ctpo-manager-onboard`, `leo-shared-routing`,
  `leo-shared-impersonate-role`, `leo-shared-superpowers-stand-ins`, `leo-shared-agent-behavior-rules`,
  `leo-admin-preferences`.
- Registry: `leo-registry`, `leo-registry-repo-concepts`.
- Adapters (tracker, error monitor, support inbox, and their Linear / Sentry / Intercom
  implementations): `leo-adapters-tracker`, `-error-monitor`, `-support-inbox`, `-linear`, `-sentry`,
  `-intercom`.
- One `-dependencies` skill per plugin (11): resolves "the `<alias>` dependency".

## Naming issues resolved (#179, 2026-12-10)

- The UX pre-launch sweep is `leo-qa-pre-launch-sweep` (QA's launch-readiness lane); the security
  one is `leo-security-pre-launch-sweep`, so the plugin prefix says which lens each covers.
- The satellite-app skill is `leo-platform-satellite-app-linking`, so it no longer collides with
  `leo-comms-handoff` (a note for a human teammate). Its capability alias `satellite-app-handoff` is unchanged.
- `leo-platform-hotfix` lives in `leo-platform` (it was `leo-prod-ops-hotfix`); the `urgent-fix` alias moved with it. <!-- renames-skip -->
- The PRD checks are folded into `leo-product-pm-reviewer` (the former `-prd-review` skill is gone).
