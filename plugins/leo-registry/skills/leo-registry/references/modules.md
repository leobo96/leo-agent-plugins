# Modules

A module is a plugin, of one of three kinds, declared in its heading. A **role** module's interface is its agent (or agents): capability aliases that resolve into it name the agent, and its skills are the role's private implementation. A **library** module has no agent facade: its interface is the skill or port an alias names. An **enforced** module exposes nothing to call: hooks and lint rules act on their own. Each section lists what the module provides (its agents and skills; each one's own description says when to use it) and which modules it depends on. Aliases resolve in `registry.md`; this file only describes the composition.

## `leo-adapters` (library)

Adapters for outside tools: vendor-neutral ports (tracker, support inbox, error monitor) and one adapter skill per product (Linear, Intercom, Sentry, Context7, Slack, Airtable) that binds a port to that product's CLI CLI commands live only here.

- skill `leo-adapters-tracker`
- skill `leo-adapters-support-inbox`
- skill `leo-adapters-error-monitor`
- skill `leo-adapters-linear`
- skill `leo-adapters-intercom`
- skill `leo-adapters-sentry`
- skill `leo-adapters-launchdarkly`
- skill `leo-adapters-context7`
- skill `leo-adapters-slack`
- skill `leo-adapters-airtable`

Depends on: none (independent; callers reach its ports through the registry)

## `leo-admin` (library)

Admin skills for the plugin owner: user-invoked commands (hotfix, ship, promote, backport and more, each with disable-model-invocation: true) and the owner's personal working preferences.

- skill `leo-admin-preferences`

Depends on: `leo-registry`

## `leo-comms` (library)

Communication skills: write a handoff note for a human teammate, draft team-channel messages and transactional email copy, and build slide decks as Claude artifacts (audience, message and artifact mechanics; slide design itself is consumed through the `slide-design` dependency).

- skill `leo-comms-create-slides-artifact`
- skill `leo-comms-handoff`
- skill `leo-comms-write-team-messages`

Depends on: `leo-registry`

## `leo-copywriter` (library)

Copywriting skills for Leo's personal surfaces, as a builder/reviewer split: a copy builder that drafts from a brief and claim ledger, and one hard copy-review engine (diagnosis, seven sweeps, reader test, claim ledger, findings P0-P3, score), each with one reference per content type. Scope today is personal-site copy and work notes. Housed in leo-agent-plugins for now; intended to move to its own repository later.

- skill `leo-copywriter-copy-builder`
- skill `leo-copywriter-copy-reviewer`

Depends on: `leo-registry`

## `leo-dev-ex` (role)

DevEx skills: improve agent capabilities, set context, change model mix, codebase health (monorepo, declutter), enforcement discovery.

- agent `leo-dev-ex-reviewer`
- agent `leo-dev-ex`
- skill `leo-dev-ex-add-skills-to-organization`
- skill `leo-dev-ex-analytics-tracking-audit`
- skill `leo-dev-ex-command-to-skill-alias`
- skill `leo-dev-ex-cut-text`
- skill `leo-dev-ex-find-enforcement-opportunities`
- skill `leo-dev-ex-monorepo-health-check`
- skill `leo-dev-ex-repo-declutter-cleanup`
- skill `leo-dev-ex-session-prompt-audit`

Depends on: `leo-registry`

## `leo-guardians` (enforced)

Session and tool hooks, workflow guards and Biome lint plugins. No skills, no agents, no registry entry: nothing calls it, it acts on tool calls, lint and test. Independent: it names no other module and no alias resolves into it.

Depends on: none (independent)

## `leo-librarian` (library)

Librarian skills: docs governance — every doc produced is saved in docs/raw_sources/ as the source of truth, and the curate-wiki process reads from raw_sources to keep the wiki updated.

- skill `leo-librarian-curate-wiki`
- skill `leo-librarian-docs-governance`

Depends on: `leo-registry`

## `leo-platform` (role)

Platform and release skills: SST stage ops, cloud infrastructure management, ship PRs, promotion PRs, git flow release, back-port, retarget branch, persisted schema migration — platform/release manager for prod deployments.

- agent `leo-platform`
- skill `leo-platform-backport`
- skill `leo-platform-git-flow-release`
- skill `leo-platform-hotfix`
- skill `leo-platform-merge-gate`
- skill `leo-platform-persisted-schema-migration`
- skill `leo-platform-pr-hygiene-gate`
- skill `leo-platform-preflight-checks`
- skill `leo-platform-promote`
- skill `leo-platform-retarget-branch`
- skill `leo-platform-satellite-app-linking`
- skill `leo-platform-ship`
- skill `leo-platform-sst-stage-ops`

Depends on: `leo-registry`

## `leo-prod-ops` (role)

Product operate & support skills: support articles, error tracker triage, Dependabot, inbox and PR-comment triage — codebase-wide audits and cleanups.

- agent `leo-product-maintain`
- skill `leo-prod-ops-nonprod-error-triage`
- skill `leo-prod-ops-prod-error-triage`
- skill `leo-prod-ops-triage-dependabot`
- skill `leo-prod-ops-triage-inbox`
- skill `leo-prod-ops-triage-pr-comments`
- skill `leo-prod-ops-write-support-articles`

Depends on: `leo-registry`

## `leo-product` (role)

Product team skills: leo-pm (idea to PRD to tracker), leo-design (canvas specs, UI motion, prototypes, user journeys, UX rules), leo-design-reviewer (leo-design critique), leo-eng (backend and frontend code), leo-eng-reviewer (convention audit, frontend load speed).

- agent `leo-design-prototype-builder`
- agent `leo-design-prototype-reviewer`
- agent `leo-design-reviewer`
- agent `leo-pm-reviewer`
- agent `leo-design`
- agent `leo-eng-reviewer`
- agent `leo-eng`
- agent `leo-pm`
- skill `leo-product-design-canvas-spec`
- skill `leo-product-design-reviewer-critique-review`
- skill `leo-product-design-ui-copy-rules`
- skill `leo-product-design-ui-motion-rules`
- skill `leo-product-design-ui-prototype-design`
- skill `leo-product-design-user-journey-flow-design`
- skill `leo-product-design-ux-rules`
- skill `leo-product-eng-app-routing-rules`
- skill `leo-product-eng-auth`
- skill `leo-product-eng-coder-spec-driven`
- skill `leo-product-eng-coding-principles`
- skill `leo-product-eng-ddd-cqrs-backend`
- skill `leo-product-eng-email`
- skill `leo-product-eng-extract-components`
- skill `leo-product-eng-frontend-api-layer`
- skill `leo-product-eng-frontend-craft-rules`
- skill `leo-product-eng-react-component-rules`
- skill `leo-product-eng-reviewer-convention-audit`
- skill `leo-product-eng-reviewer-frontend-load-speed`
- skill `leo-product-eng-security-rules`
- skill `leo-product-eng-serverless-backend`
- skill `leo-product-eng-storybook-rules`
- skill `leo-product-eng-typescript-rules`
- skill `leo-product-eng-zod-schema-rules`
- skill `leo-product-pm-create-tracker-issue`
- skill `leo-product-pm-email-practices`
- skill `leo-product-pm-idea-to-prd`
- skill `leo-product-pm-init-product-context`
- skill `leo-product-pm-plg`
- skill `leo-product-pm-prd-to-tracker-work`
- skill `leo-product-pm-reviewer`

Depends on: `leo-registry`

## `leo-visual` (library)

Visual design shared by every surface, as a library: visual foundations (hierarchy, spacing, surfaces, icons), color rules (OKLCH, contrast, dark mode), typography rules (type scale, leading, fonts), web design rules (surface modes, macrostructure, gates for landing/pricing/docs/blog/portfolio) and slide design rules (sequence, action titles, diagrams, pacing, facts-only lint for decks) and the parallel visual reviewer that is the shared visual critique base for every surface (modes Persuade/Read/Experience/Operate declared before scoring, detector taxonomy, seven-dimension critique); product review potentiates it with an Operate lens in leo-product, and the DESIGN.md init skill that records a project's visual identity layer from its real code.

- skill `leo-visual-foundations-rules`
- skill `leo-visual-color-rules`
- skill `leo-visual-typography-rules`
- skill `leo-visual-web-design-rules`
- skill `leo-visual-slide-design-rules`
- skill `leo-visual-reviewer-critique-review`
- skill `leo-visual-init-design-context`

Depends on: `leo-registry`

## `leo-qa` (role)

Quality assurance skills: independent verification before completion, test architecture and layers, test suite auditing, QA sign-off gate before shipping.

- agent `leo-qa`
- skill `leo-qa-ci-failure-fixer`
- skill `leo-qa-debug-bug-fix-verification`
- skill `leo-qa-journey-walk`
- skill `leo-qa-pre-launch-sweep`
- skill `leo-qa-sign-off`
- skill `leo-qa-test-architecture-rules`
- skill `leo-qa-test-suite-audit`

Depends on: `leo-registry`

## `leo-registry` (library)

Registry and repo vocabulary: the alias table that binds every dependency alias to a plugin, the modules map, and the repo concepts and keys. Depends on nothing; every other plugin depends on it.

- skill `leo-registry`
- skill `leo-registry-repo-concepts`

Depends on: no other module.

## `leo-ctpo` (role)

Orchestrator: sizes changes (tier S/M/L), routes and briefs work, coordinates code review; assigns issues to roles and keeps the repo orchestrator in sync.

- agent `leo-ctpo`
- skill `leo-ctpo-assign-issue`
- skill `leo-ctpo-manager-onboard`

Depends on: `leo-registry`

## `leo-security` (role)

Security verification skills: pre-launch security sweep, independent security sign-off gate before shipping.

- agent `leo-security`
- skill `leo-security-pre-launch-sweep`
- skill `leo-security-sign-off`

Depends on: `leo-registry`

## `leo-shared` (library)

Shared rules and conventions that apply to every plugin: agent behavior rules, engineer roles, impersonating a role, dev servers, feature map, what's next.

- skill `leo-shared-agent-behavior-rules`
- skill `leo-shared-dev-servers`
- skill `leo-shared-engineer-roles`
- skill `leo-shared-feature-map`
- skill `leo-shared-impersonate-role`
- skill `leo-shared-routing`
- skill `leo-shared-whats-next`

Depends on: `leo-registry`
