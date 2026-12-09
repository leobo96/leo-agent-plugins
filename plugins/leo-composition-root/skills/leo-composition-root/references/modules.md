# Modules

A module is a plugin. Each section lists what the module provides (its agents and skills, referred to by the short name after the plugin prefix) and which modules it depends on (declared in its own dependencies skill).

## `leo-admin-commands`

User-invoked commands only: add rule, hotfix, ship, promote, backport, pre-PR gate, and more. Each command sets disable-model-invocation: true.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-admin-commands-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-admin-commands plugin depends on, what it... |

Depends on: no other module.

## `leo-composition-root`

Composition root: maps the roles that plugins refer to onto the actual agents, skills and plugins that implement them, so no plugin has to name another.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-composition-root` | `leo-composition-root` | when a skill or agent refers to a module (a plugin it depends on, such as the `leo-platform`... |
| skill | `leo-composition-root-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-composition-root plugin depends on, what it... |

Depends on: no other module.

## `leo-constitution`

Leo's core skills plugin: agent behavior rules, engineer roles, repo concepts, and superpowers stand-ins.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-constitution-agent-behavior-rules` | `agent-behavior-rules` | when a request is ambiguous or large, when answering or reviewing in chat, spawning subagents,... |
| skill | `leo-constitution-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-constitution plugin depends on, what it uses... |
| skill | `leo-constitution-engineer-roles` | `engineer-roles` | when the user asks about product engineer vs platform engineer roles, what each does, or how work... |
| skill | `leo-constitution-repo-concepts` | `repo-concepts` | when a skill or agent names a repo-specific concept such as the base branch, tracker,... |
| skill | `leo-constitution-superpowers-stand-ins` | `superpowers-stand-ins` | when planning, executing, reviewing or finishing a non-trivial change and the matching... |

Depends on: `leo-ctpo`, `leo-dev-ex`, `leo-platform`, `leo-prodops`, `leo-product`, `leo-qa`, `leo-security`, `leo-soft-skills`

## `leo-ctpo`

Tech Lead / EM skills: size changes (tier S/M/L), route and brief work, coordinate code review; spec-driven development lifecycle; policy/exec refactoring.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-ctpo` | `leo-ctpo` | Tech Lead / EM for code changes in the main session (org-wide orchestrator). Sizes each change... |
| skill | `leo-ctpo-assign-issue` | `assign-issue` | when a set of issues or use-cases is owned by leo-ctpo: size each one, decide which role one layer... |
| skill | `leo-ctpo-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-ctpo plugin depends on, what it uses from... |

Depends on: `leo-constitution`, `leo-dev-ex`, `leo-librarian`, `leo-platform`, `leo-prodops`, `leo-product`, `leo-qa`, `leo-security`, `leo-soft-skills`

## `leo-dev-ex`

DevEx skills: improve agent capabilities, set context, change model mix, codebase health (monorepo, declutter), enforcement discovery.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-dev-ex-reviewer` | `reviewer` | DevEx reviewer agent. Read-only completeness and scope review of dev-ex output: bulk rewrites,... |
| agent | `leo-dev-ex` | `leo-dev-ex` | DevEx agent. Improves agent capabilities and codebase health: add rules, find enforcement... |
| skill | `leo-dev-ex-add-rule` | `leo-dev-ex-add-rule` | when adding a coding rule as one bullet to a skill (picks the target skill and section, dry run,... |
| skill | `leo-dev-ex-add-skill-to-organization` | `add-skill-to-organization` | when a new or unplaced skill (or a set of skills) must be assigned to the plugin and role agent... |
| skill | `leo-dev-ex-analytics-tracking-audit` | `analytics-tracking-audit` | when auditing, planning or implementing product-analytics tracking for a feature, or when asked... |
| skill | `leo-dev-ex-command-to-skill-alias` | `command-to-skill-alias` | when converting a user-invoked command into a skill with an alias command. |
| skill | `leo-dev-ex-cut-text` | `cut-text` | when text must get shorter without losing a fact - a skill, agent prompt, CLAUDE.md block, README,... |
| skill | `leo-dev-ex-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-dev-ex plugin depends on, what it uses from... |
| skill | `leo-dev-ex-find-enforcement-opportunities` | `find-enforcement-opportunities` | when looking for skill rules that a Grit lint rule or a post-edit hook could enforce, measuring... |
| skill | `leo-dev-ex-fold-corpus-rules` | `fold-corpus-rules` | when folding a corpus of rules from any source into their owning skill's references/ as generic,... |
| skill | `leo-dev-ex-monorepo-health-check` | `monorepo-health-check` | when auditing monorepo health — typechecking, dependency resolution, lockfile conflicts, workspace... |
| skill | `leo-dev-ex-repo-declutter-cleanup` | `repo-declutter-cleanup` | when auditing repo-plus-setup hygiene — scouts find, the developer picks, edits land in small... |
| skill | `leo-dev-ex-session-prompt-audit` | `session-prompt-audit` | when asked to audit session logs for prompts the user always answers the same way, or to make the... |
| skill | `leo-dev-ex-skill-policy-exec-refactor` | `skill-policy-exec-refactor` | when asked to split a skill's policy (rules, output contract) from its execution (commands,... |

Depends on: `leo-constitution`, `leo-platform`, `leo-prodops`, `leo-product`, `leo-qa`, `leo-soft-skills`

## `leo-guardians`

Leo's guard plugin: SessionStart/PreToolUse/Stop hooks, workflow guards, and Biome GritQL lint plugins.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-guardians-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-guardians plugin depends on, what it uses... |

Depends on: no other module.

## `leo-librarian`

Librarian skills: docs governance — every doc produced is saved in docs/raw_sources/ as the source of truth, and the curate-wiki process reads from raw_sources to keep the wiki updated.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-librarian-curate-wiki` | `curate-wiki` | when asked to curate or refresh a repo's LLM wiki from its raw sources, proposing each article... |
| skill | `leo-librarian-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-librarian plugin depends on, what it uses... |
| skill | `leo-librarian-docs-governance` | `docs-governance` | when auditing that every doc produced is saved in docs/raw_sources/ (committed) or .docs/... |

Depends on: `leo-constitution`, `leo-prodops`, `leo-product`

## `leo-personal`

Personal preference skills for the plugin owner: how the user wants agents to behave, such as skipping confirmations the harness would auto-approve in bypass mode.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-personal-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-personal plugin depends on, what it uses from... |
| skill | `leo-personal-preferences` | `preferences` | when about to ask the user for a confirmation, approval or go-ahead, or when choosing how much to... |

Depends on: `leo-constitution`

## `leo-platform`

Platform and release skills: SST stage ops, cloud infrastructure management, ship PRs, promotion PRs, git flow release, back-port, retarget branch, persisted schema migration — platform/release manager for prod deployments.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-platform` | `leo-platform` | Platform / DevOps agent (release manager). Owns pipeline infrastructure and release tooling: ship... |
| skill | `leo-platform-backport` | `backport` | when the base branch must be merged back into the integration branch after a squash, a hotfix or a... |
| skill | `leo-platform-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-platform plugin depends on, what it uses from... |
| skill | `leo-platform-git-flow-release` | `git-flow-release` | when committing, branching, rebasing, force-pushing, opening or merging a PR, working with git... |
| skill | `leo-platform-merge-gate` | `merge-gate` | when a PR is about to be merged or landed and a verdict is needed first. Decides per PR whether to... |
| skill | `leo-platform-persisted-schema-migration` | `persisted-schema-migration` | when changing a persisted row's stored shape or renaming persisted keys the web reads, or deciding... |
| skill | `leo-platform-pr-hygiene-gate` | `pr-hygiene-gate` | when running the pre-PR hygiene gate before opening or updating a PR, or linting a PR body (number... |
| skill | `leo-platform-preflight-checks` | `preflight-checks` | when starting or shipping a ticket, opening a branch for a tracker issue, or before a hotfix,... |
| skill | `leo-platform-promote` | `promote` | when opening or updating a promotion draft PR between long-lived branches (changelog by tracker... |
| skill | `leo-platform-retarget-branch` | `leo-platform-retarget-branch` | when a PR is CONFLICTING and must be rebased (rebasing the lower branch of a stack silently closes... |
| skill | `leo-platform-satellite-app-handoff` | `satellite-app-handoff` | when creating a new web app that the main app sends users to (internal tool, admin or companion... |
| skill | `leo-platform-ship` | `ship` | when asked to ship or merge and clean up a PR - opens the PR if none exists, runs the local gates,... |
| skill | `leo-platform-sst-stage-ops` | `sst-stage-ops` | when a change removes a CloudFormation export (two-wave plan), when an error-monitoring issue is a... |

Depends on: `leo-constitution`, `leo-prodops`, `leo-product`, `leo-qa`, `leo-security`

## `leo-prodops`

Product operate & support skills: analytics tracking audit, support articles, error tracker triage, Dependabot, hotfix — codebase-wide audits and cleanups.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-product-maintain` | `leo-product-maintain` | Maintainer hand: error tracker triage, Dependabot, customer-support-facing ops. Receives... |
| skill | `leo-prodops-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-prodops plugin depends on, what it uses from... |
| skill | `leo-prodops-hotfix` | `hotfix` | when a fix must reach production without waiting for the next integration-to-base promotion,... |
| skill | `leo-prodops-nonprod-error-triage` | `nonprod-error-triage` | when listing and triaging unresolved NON-PROD error-monitoring issues (staging, dev, personal... |
| skill | `leo-prodops-prod-error-triage` | `prod-error-triage` | when triaging unresolved PROD error-monitoring issues (ranked by user and revenue impact), or when... |
| skill | `leo-prodops-triage-dependabot` | `triage-dependabot` | when asked to triage open Dependabot PRs, giving one verdict per PR (READY, NEEDS-WORK or BLOCK)... |
| skill | `leo-prodops-write-support-articles` | `write-support-articles` | when writing or revising support-center articles so the inbox's AI agent can auto-answer recurring... |

Depends on: `leo-constitution`, `leo-dev-ex`, `leo-platform`, `leo-product`, `leo-qa`

## `leo-product`

Product team skills: leo-pm (idea to PRD to tracker), leo-design (canvas specs, UI motion, prototypes, user journeys, UX rules), leo-design-reviewer (leo-design critique), leo-eng (backend and frontend code), leo-eng-reviewer (convention audit, frontend load speed). PM and leo-head-of-product impersonate all roles.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-design-reviewer` | `leo-design-reviewer` | Design-review hand: conducts leo-design reviews and critiques (rendered and usability lenses; the... |
| agent | `leo-design` | `leo-design` | Designer hand: canvas specs, UI motion, prototype designs, user journey flows and UX rules.... |
| agent | `leo-eng-reviewer` | `leo-eng-reviewer` | Eng-reviewer hand: audits code diffs against committed conventions (convention audit) and reviews... |
| agent | `leo-eng` | `leo-eng` | Coder hand: implements backend and frontend code — DDD/CQRS/FCIS backend modules, app routing,... |
| agent | `leo-head-of-product` | `leo-head-of-product` | Product team lead and hub: directs every product role (leo-pm, leo-design, leo-design-reviewer,... |
| agent | `leo-pm` | `leo-pm` | Product lead: decides PRDs from ideas, turns PRDs into tracker work, creates tracker issues, and... |
| skill | `leo-product-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-product plugin depends on, what it uses from... |
| skill | `leo-product-design-canvas-spec` | `design-canvas-spec` | when asked to leo-design a canvas component before any implementation - specify slots, props,... |
| skill | `leo-product-design-color-rules` | `design-color-rules` | when picking, converting or auditing CSS colors in OKLCH - hex or HSL migration, tonal scales and... |
| skill | `leo-product-design-reviewer-critique-review` | `design-reviewer-critique-review` | when asked for a leo-design review, critique, UI review, leo-design QA, a score or "is this ready"... |
| skill | `leo-product-design-typography-rules` | `design-typography-rules` | when choosing or fixing text on the web - typefaces and font files, variable-font axes, type scale,... |
| skill | `leo-product-design-ui-copy-rules` | `design-ui-copy-rules` | when writing or reviewing user-facing copy, translation/glossary content, or Italian copy. The... |
| skill | `leo-product-design-ui-motion-rules` | `design-ui-motion-rules` | when adding, reviewing or debugging UI animation and interaction feel - whether to animate, easing... |
| skill | `leo-product-design-ui-prototype-design` | `design-ui-prototype-design` | when asked to prototype a page or feature from meeting notes or requirements as a decision aid,... |
| skill | `leo-product-design-user-journey-flow-design` | `design-user-journey-flow-design` | when asked to leo-design an interaction flow (user journey with states, transitions and edge cases)... |
| skill | `leo-product-design-ux-rules` | `design-ux-rules` | when building or reviewing user-facing forms, entity add/edit/remove flows, empty states,... |
| skill | `leo-product-design-visual-foundations-rules` | `design-visual-foundations-rules` | when designing or auditing how an interface looks - hierarchy, spacing, states, icons, shadows and... |
| skill | `leo-product-eng-app-routing-rules` | `eng-app-routing-rules` | when writing or reviewing routing code - TanStack Router code-based route trees, layout guards,... |
| skill | `leo-product-eng-better-auth` | `eng-better-auth` | when implementing authentication with Better Auth in a TypeScript app - sign-in, email and... |
| skill | `leo-product-eng-coder-spec-driven` | `eng-coder-spec-driven` | when implementing or refactoring code as a coder subagent (backend, frontend or any other type) -... |
| skill | `leo-product-eng-coding-principles` | `eng-coding-principles` | when designing classes or layers, deciding whether to add an abstraction, dependency, flag or... |
| skill | `leo-product-eng-ddd-cqrs-backend` | `eng-ddd-cqrs-backend` | when writing or reviewing backend TypeScript organised as DDD/CQRS modules with constructor DI -... |
| skill | `leo-product-eng-email` | `eng-email` | when building email features in code - React email templates, sending and receiving with Resend,... |
| skill | `leo-product-eng-extract-components` | `eng-extract-components` | when extracting reusable components or leo-design tokens from an app codebase, consolidating... |
| skill | `leo-product-eng-frontend-api-layer` | `eng-frontend-api-layer` | when writing or reviewing TanStack Query hooks, query/command files, cache keys, mock fixtures for... |
| skill | `leo-product-eng-frontend-craft-rules` | `eng-frontend-craft-rules` | when building or reviewing frontend UI code for speed (long lists, fonts, layout shift), forms and... |
| skill | `leo-product-eng-react-component-rules` | `eng-react-component-rules` | when writing or reviewing React 19 + TypeScript + Tailwind UI code - components, pages,... |
| skill | `leo-product-eng-reviewer-convention-audit` | `eng-reviewer-convention-audit` | when auditing the current git diff against this repo's committed conventions (CLAUDE.md,... |
| skill | `leo-product-eng-reviewer-frontend-load-speed` | `eng-reviewer-frontend-load-speed` | when building or reviewing frontend screens for perceived speed (loading states, prefetching,... |
| skill | `leo-product-eng-scaffold-backend-module` | `eng-scaffold-backend-module` | when scaffolding a new backend module (gen:module) or, with the es argument, a new event-sourced... |
| skill | `leo-product-eng-security-rules` | `eng-security-rules` | when writing or reviewing code that takes untrusted input, loads a record for a caller, stores or... |
| skill | `leo-product-eng-serverless-backend` | `eng-serverless-backend` | when writing or reviewing AWS Lambda entry points, SST stacks/env wiring, Hono routes, DynamoDB... |
| skill | `leo-product-eng-storybook-rules` | `eng-storybook-rules` | when writing or reviewing Storybook stories, i18n glossary implementation, shadcn primitive... |
| skill | `leo-product-eng-typescript-rules` | `eng-typescript-rules` | when writing or reviewing TypeScript that writes comments, declares constants, enum-like unions,... |
| skill | `leo-product-eng-zod-schema-rules` | `eng-zod-schema-rules` | when writing or reviewing zod schemas for entities, add/edit commands, read models, forms, or repo... |
| skill | `leo-product-pm-create-tracker-issue` | `pm-create-tracker-issue` | when authoring a tracker issue in two parts (engineer view, then agent context); tracker, key and... |
| skill | `leo-product-pm-email-practices` | `pm-email-practices` | when deciding product email strategy before any template is built - which emails to send, the... |
| skill | `leo-product-pm-idea-to-prd` | `pm-idea-to-prd` | when a marketing or product idea (campaign, offer, pricing, new flow) has to become a spec and a... |
| skill | `leo-product-pm-plg` | `pm-plg` | when planning or reviewing product-led growth for a feature - design a PLG strategy from an issue,... |
| skill | `leo-product-pm-prd-to-tracker-work` | `pm-prd-to-tracker-work` | when a feature with a PRD page has to become or stay tracker work (milestones, macro issues,... |
| skill | `leo-product-pm-reviewer` | `pm-reviewer` | when reviewing PM output — PRD quality, tracker completeness, acceptance criteria clarity. Sidecar... |
| skill | `leo-product-pm-reviewer-prd-review` | `pm-reviewer-prd-review` | when auditing a PRD page written by leo-pm, checking problem statement, success metrics, acceptance... |

Depends on: `leo-constitution`, `leo-ctpo`, `leo-dev-ex`, `leo-platform`, `leo-prodops`, `leo-qa`, `leo-security`, `leo-soft-skills`

## `leo-qa`

Quality assurance skills: independent verification before completion, test architecture and layers, test suite auditing, QA sign-off gate before shipping.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-qa` | `leo-qa` | QA hand: independent verification before completion, test architecture and audits, journey walks,... |
| skill | `leo-qa-ci-failure-fixer` | `ci-failure-fixer` | when CI is failing on a PR or branch, or when reading the advisory CI results of a pushed commit,... |
| skill | `leo-qa-debug-bug-fix-verification` | `debug-bug-fix-verification` | when asked to fix or investigate a bug or failing test, to prove something exists, is still used or... |
| skill | `leo-qa-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-qa plugin depends on, what it uses from each... |
| skill | `leo-qa-journey-walk` | `journey-walk` | when a feature with a purchase, redeem, sign-up, invite or transactional email is planned, finished... |
| skill | `leo-qa-pre-launch-sweep` | `pre-launch-sweep` | when a web app is about to launch or a release needs a pre-launch sweep across accessibility,... |
| skill | `leo-qa-sign-off` | `sign-off` | when asked to sign off a PR before shipping to prod — independent QA verification that the change... |
| skill | `leo-qa-test-architecture-rules` | `test-architecture-rules` | when writing, reviewing or restructuring tests - vitest, Playwright UI/e2e specs, spies and mocks,... |
| skill | `leo-qa-test-suite-audit` | `test-suite-audit` | when auditing or speeding up a test suite (strategy, CI speed, flaky tests, import-time slowness,... |

Depends on: `leo-constitution`, `leo-dev-ex`, `leo-platform`, `leo-product`, `leo-security`

## `leo-security`

Security verification skills: pre-launch security sweep, independent security sign-off gate before shipping.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| agent | `leo-security` | `leo-security` | Security hand: independent security sweep and the security sign-off gate for a security-relevant... |
| skill | `leo-security-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-security plugin depends on, what it uses from... |
| skill | `leo-security-pre-launch-sweep` | `pre-launch-sweep` | when a release or a security-relevant change needs a security sweep before ship: ownership checks,... |
| skill | `leo-security-sign-off` | `sign-off` | when asked to sign off a PR or release for security before shipping to prod: independent... |

Depends on: `leo-platform`, `leo-prodops`, `leo-product`, `leo-qa`

## `leo-soft-skills`

Soft skills that sit outside the role hierarchy and every agent can rely on: agent behavior rules, engineer roles, repo concepts, superpowers stand-ins, and manager onboarding/playbook.

| Kind | Provides | Short name | Use when |
|---|---|---|---|
| skill | `leo-soft-skills-create-slides-artifact` | `create-slides-artifact` | when asked to make a slide deck, presentation or handoff deck as a Claude artifact, or to restyle... |
| skill | `leo-soft-skills-dependencies` | `dependencies` | when you need to know which modules (plugins) the leo-soft-skills plugin depends on, what it uses... |
| skill | `leo-soft-skills-dev-servers` | `dev-servers` | when starting the dev servers or Storybook for the current worktree, after checking the gitignored... |
| skill | `leo-soft-skills-feature-map` | `feature-map` | when starting work in a repo and a feature map exists or is missing, before planning or briefing a... |
| skill | `leo-soft-skills-handoff` | `handoff` | when writing a handoff note for a human teammate taking over this work - TL;DR, what is done,... |
| skill | `leo-soft-skills-impersonate-role` | `impersonate-role` | when a lead agent must carry a role's work itself instead of spawning it, when a brief says to act... |
| skill | `leo-soft-skills-manager-onboard` | `manager-onboard` | when the `leo-ctpo` module is stale (SessionStart says so), a repo's orchestrator changed, or Leo... |
| skill | `leo-soft-skills-manager-playbook` | `manager-playbook` | when the `leo-ctpo` module or the `leo-product` module (leo-head-of-product) sizes a change (tier... |
| skill | `leo-soft-skills-whats-next` | `whats-next` | when asked what is next, where things stand, or for a progress bar ("pb"), reporting open PRs,... |
| skill | `leo-soft-skills-write-team-messages` | `write-team-messages` | when drafting a team-channel message or transactional email copy that introduces a sequence with a... |

Depends on: `leo-constitution`, `leo-ctpo`, `leo-platform`, `leo-product`, `leo-qa`
