# Modules

A module is a plugin. Each section lists what the module provides (its agents and skills) and which modules it depends on. How a plugin reaches a dependency is in its own `<plugin>-dependencies` skill, the single entry point; this file only describes the composition.

## `leo-adapters`

Adapters for outside tools: vendor-neutral ports (tracker, support inbox, error monitor) and one adapter skill per product (Linear, Intercom, Sentry) that binds a port to that product's MCP tools. MCP tool names live only here.

| Kind | Provides | Use when |
|---|---|---|
| skill | `leo-adapters-dependencies` | when you meet "the `<alias>` dependency" in the leo-adapters plugin and need the module and skill or agent it stands for. |
| skill | `leo-adapters-tracker` | when a skill needs the repo's issue tracker and must not name a vendor: the tracker port and its adapter choice. |
| skill | `leo-adapters-support-inbox` | when a skill needs the repo's support inbox: the support-inbox port and its adapter choice. |
| skill | `leo-adapters-error-monitor` | when a skill needs the repo's error-monitoring tool: the error-monitor port and its adapter choice. |
| skill | `leo-adapters-linear` | when the repo's Tracker is Linear: connection, tool mapping, permissions and Linear mechanics. |
| skill | `leo-adapters-intercom` | when the repo's Support inbox is Intercom: tool mapping, permissions and Intercom API notes. |
| skill | `leo-adapters-sentry` | when the repo's Error monitoring is Sentry: tool mapping and permissions. |

Depends on: none (independent; callers reach its ports through the registry)

## `leo-admin`

Admin skills for the plugin owner: user-invoked commands (hotfix, ship, promote, backport and more, each with disable-model-invocation: true) and the owner's personal working preferences.

| Kind | Provides | Use when |
|---|---|---|
| skill | `leo-admin-dependencies` | when you meet "the `<alias>` dependency" in the leo-admin plugin and need the module and... |
| skill | `leo-admin-preferences` | when about to ask the user for a confirmation, approval or go-ahead, or when choosing how much to... |

Depends on: `leo-registry`

## `leo-comms`

Communication skills: write a handoff note for a human teammate, draft team-channel messages and transactional email copy, and build slide decks as Claude artifacts.

| Kind | Provides | Use when |
|---|---|---|
| skill | `leo-comms-create-slides-artifact` | when asked to make a slide deck, presentation or handoff deck as a Claude artifact, or to restyle... |
| skill | `leo-comms-dependencies` | when you meet "the `<alias>` dependency" in the leo-comms plugin and need the module and skill or agent it stands for, what to do when it is not installed, or when adding a dependency to this plugin. |
| skill | `leo-comms-handoff` | when writing a handoff note for a human teammate taking over this work - TL;DR, what is done,... |
| skill | `leo-comms-write-team-messages` | when drafting a team-channel message or transactional email copy that introduces a sequence with a... |

Depends on: `leo-registry`

## `leo-dev-ex`

DevEx skills: improve agent capabilities, set context, change model mix, codebase health (monorepo, declutter), enforcement discovery.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-dev-ex-reviewer` | DevEx reviewer agent. Read-only completeness and scope review of dev-ex output: bulk rewrites,... |
| agent | `leo-dev-ex` | DevEx agent. Improves agent capabilities and codebase health: add rules, find enforcement... |
| skill | `leo-dev-ex-add-rule` | when adding a coding rule as one bullet to a skill (picks the target skill and section, dry run,... |
| skill | `leo-dev-ex-add-skill-to-organization` | when a new or unplaced skill (or a set of skills) must be assigned to the plugin and role agent... |
| skill | `leo-dev-ex-analytics-tracking-audit` | when auditing, planning or implementing product-analytics tracking for a feature, or when asked... |
| skill | `leo-dev-ex-command-to-skill-alias` | when converting a user-invoked command into a skill with an alias command. |
| skill | `leo-dev-ex-cut-text` | when text must get shorter without losing a fact - a skill, agent prompt, CLAUDE.md block, README,... |
| skill | `leo-dev-ex-dependencies` | when you meet "the `<alias>` dependency" in the leo-dev-ex plugin and need the module and skill or... |
| skill | `leo-dev-ex-find-enforcement-opportunities` | when looking for skill rules that a Grit lint rule or a post-edit hook could enforce, measuring... |
| skill | `leo-dev-ex-fold-corpus-rules` | when folding a corpus of rules from any source into their owning skill's references/ as generic,... |
| skill | `leo-dev-ex-monorepo-health-check` | when auditing monorepo health — typechecking, dependency resolution, lockfile conflicts, workspace... |
| skill | `leo-dev-ex-repo-declutter-cleanup` | when auditing repo-plus-setup hygiene — scouts find, the developer picks, edits land in small... |
| skill | `leo-dev-ex-session-prompt-audit` | when asked to audit session logs for prompts the user always answers the same way, or to make the... |
| skill | `leo-dev-ex-skill-policy-exec-refactor` | when asked to split a skill's policy (rules, output contract) from its execution (commands,... |

Depends on: `leo-registry`

## `leo-librarian`

Librarian skills: docs governance — every doc produced is saved in docs/raw_sources/ as the source of truth, and the curate-wiki process reads from raw_sources to keep the wiki updated.

| Kind | Provides | Use when |
|---|---|---|
| skill | `leo-librarian-curate-wiki` | when asked to curate or refresh a repo's LLM wiki from its raw sources, proposing each article... |
| skill | `leo-librarian-dependencies` | when you meet "the `<alias>` dependency" in the leo-librarian plugin and need the module and skill... |
| skill | `leo-librarian-docs-governance` | when auditing that every doc produced is saved in docs/raw_sources/ (committed) or .docs/... |

Depends on: `leo-registry`

## `leo-platform`

Platform and release skills: SST stage ops, cloud infrastructure management, ship PRs, promotion PRs, git flow release, back-port, retarget branch, persisted schema migration — platform/release manager for prod deployments.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-platform` | Platform / DevOps agent (release manager). Owns pipeline infrastructure and release tooling: ship... |
| skill | `leo-platform-backport` | when the base branch must be merged back into the integration branch after a squash, a hotfix or a... |
| skill | `leo-platform-dependencies` | when you meet "the `<alias>` dependency" in the leo-platform plugin and need the module and skill... |
| skill | `leo-platform-git-flow-release` | when committing, branching, rebasing, force-pushing, opening or merging a PR, working with git... |
| skill | `leo-platform-merge-gate` | when a PR is about to be merged or landed and a verdict is needed first. Decides per PR whether to... |
| skill | `leo-platform-persisted-schema-migration` | when changing a persisted row's stored shape or renaming persisted keys the web reads, or deciding... |
| skill | `leo-platform-pr-hygiene-gate` | when running the pre-PR hygiene gate before opening or updating a PR, or linting a PR body (number... |
| skill | `leo-platform-preflight-checks` | when starting or shipping a ticket, opening a branch for a tracker issue, or before a hotfix,... |
| skill | `leo-platform-promote` | when opening or updating a promotion draft PR between long-lived branches (changelog by tracker... |
| skill | `leo-platform-retarget-branch` | when a PR is CONFLICTING and must be rebased (rebasing the lower branch of a stack silently closes... |
| skill | `leo-platform-satellite-app-linking` | when creating a new web app that the main app sends users to (internal tool, admin or companion... |
| skill | `leo-platform-ship` | when asked to ship or merge and clean up a PR - opens the PR if none exists, runs the local gates,... |
| skill | `leo-platform-sst-stage-ops` | when a change removes a CloudFormation export (two-wave plan), when an error-monitoring issue is a... |

Depends on: `leo-registry`

## `leo-prod-ops`

Product operate & support skills: analytics tracking audit, support articles, error tracker triage, Dependabot, hotfix — codebase-wide audits and cleanups.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-product-maintain` | Maintainer hand: error tracker triage, Dependabot, customer-support-facing ops. Receives... |
| skill | `leo-prod-ops-dependencies` | when you meet "the `<alias>` dependency" in the leo-prod-ops plugin and need the module and skill... |
| skill | `leo-platform-hotfix` | when a fix must reach production without waiting for the next integration-to-base promotion,... |
| skill | `leo-prod-ops-nonprod-error-triage` | when listing and triaging unresolved NON-PROD error-monitoring issues (staging, dev, personal... |
| skill | `leo-prod-ops-prod-error-triage` | when triaging unresolved PROD error-monitoring issues (ranked by user and revenue impact), or when... |
| skill | `leo-prod-ops-triage-dependabot` | when asked to triage open Dependabot PRs, giving one verdict per PR (READY, NEEDS-WORK or BLOCK)... |
| skill | `leo-prod-ops-write-support-articles` | when writing or revising support-center articles so the inbox's AI agent can auto-answer recurring... |

Depends on: `leo-registry`

## `leo-product`

Product team skills: leo-pm (idea to PRD to tracker), leo-design (canvas specs, UI motion, prototypes, user journeys, UX rules), leo-design-reviewer (leo-design critique), leo-eng (backend and frontend code), leo-eng-reviewer (convention audit, frontend load speed). PM and leo-head-of-product impersonate all roles.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-design-reviewer` | Design-review hand: conducts leo-design reviews and critiques (rendered and usability lenses; the... |
| agent | `leo-pm-reviewer` | PM-review hand: audits PRD pages and tracker completeness and outputs a scored PRD audit report. Sidecar oversight of leo-pm. |
| agent | `leo-design` | Designer hand: canvas specs, UI motion, prototype designs, user journey flows and UX rules.... |
| agent | `leo-eng-reviewer` | Eng-reviewer hand: audits code diffs against committed conventions (convention audit) and reviews... |
| agent | `leo-eng` | Coder hand: implements backend and frontend code — DDD/CQRS/FCIS backend modules, app routing,... |
| agent | `leo-head-of-product` | Product team lead and hub: directs every product role (leo-pm, leo-pm-reviewer, leo-design, leo-design-reviewer,... |
| agent | `leo-pm` | Product lead: decides PRDs from ideas, turns PRDs into tracker work, creates tracker issues, and... |
| skill | `leo-product-dependencies` | when you meet "the `<alias>` dependency" in the leo-product plugin and need the module and skill or... |
| skill | `leo-product-design-canvas-spec` | when asked to leo-design a canvas component before any implementation - specify slots, props,... |
| skill | `leo-product-design-color-rules` | when picking, converting or auditing CSS colors in OKLCH - hex or HSL migration, tonal scales and... |
| skill | `leo-product-design-reviewer-critique-review` | when asked for a leo-design review, critique, UI review, leo-design QA, a score or "is this ready"... |
| skill | `leo-product-design-typography-rules` | when choosing or fixing text on the web - typefaces and font files, variable-font axes, type scale,... |
| skill | `leo-product-design-ui-copy-rules` | when writing or reviewing user-facing copy, translation/glossary content, or Italian copy. The... |
| skill | `leo-product-design-ui-motion-rules` | when adding, reviewing or debugging UI animation and interaction feel - whether to animate, easing... |
| skill | `leo-product-design-ui-prototype-design` | when asked to prototype a page or feature from meeting notes or requirements as a decision aid,... |
| skill | `leo-product-design-user-journey-flow-design` | when asked to leo-design an interaction flow (user journey with states, transitions and edge cases)... |
| skill | `leo-product-design-ux-rules` | when building or reviewing user-facing forms, entity add/edit/remove flows, empty states,... |
| skill | `leo-product-design-visual-foundations-rules` | when designing or auditing how an interface looks - hierarchy, spacing, states, icons, shadows and... |
| skill | `leo-product-eng-app-routing-rules` | when writing or reviewing routing code - TanStack Router code-based route trees, layout guards,... |
| skill | `leo-product-eng-better-auth` | when implementing authentication with Better Auth in a TypeScript app - sign-in, email and... |
| skill | `leo-product-eng-coder-spec-driven` | when implementing or refactoring code as a coder subagent (backend, frontend or any other type) -... |
| skill | `leo-product-eng-coding-principles` | when designing classes or layers, deciding whether to add an abstraction, dependency, flag or... |
| skill | `leo-product-eng-ddd-cqrs-backend` | when writing or reviewing backend TypeScript organised as DDD/CQRS modules with constructor DI -... |
| skill | `leo-product-eng-email` | when building email features in code - React email templates, sending and receiving with Resend,... |
| skill | `leo-product-eng-extract-components` | when extracting reusable components or leo-design tokens from an app codebase, consolidating... |
| skill | `leo-product-eng-frontend-api-layer` | when writing or reviewing TanStack Query hooks, query/command files, cache keys, mock fixtures for... |
| skill | `leo-product-eng-frontend-craft-rules` | when building or reviewing frontend UI code for speed (long lists, fonts, layout shift), forms and... |
| skill | `leo-product-eng-web-pre-launch-sweep` | when a web app is about to launch or a release needs a pre-launch sweep across accessibility,... |
| skill | `leo-product-eng-react-component-rules` | when writing or reviewing React 19 + TypeScript + Tailwind UI code - components, pages,... |
| skill | `leo-product-eng-reviewer-convention-audit` | when auditing the current git diff against this repo's committed conventions (CLAUDE.md,... |
| skill | `leo-product-eng-reviewer-frontend-load-speed` | when building or reviewing frontend screens for perceived speed (loading states, prefetching,... |
| skill | `leo-product-eng-scaffold-backend-module` | when scaffolding a new backend module (gen:module) or, with the es argument, a new event-sourced... |
| skill | `leo-product-eng-security-rules` | when writing or reviewing code that takes untrusted input, loads a record for a caller, stores or... |
| skill | `leo-product-eng-serverless-backend` | when writing or reviewing AWS Lambda entry points, SST stacks/env wiring, Hono routes, DynamoDB... |
| skill | `leo-product-eng-storybook-rules` | when writing or reviewing Storybook stories, i18n glossary implementation, shadcn primitive... |
| skill | `leo-product-eng-typescript-rules` | when writing or reviewing TypeScript that writes comments, declares constants, enum-like unions,... |
| skill | `leo-product-eng-zod-schema-rules` | when writing or reviewing zod schemas for entities, add/edit commands, read models, forms, or repo... |
| skill | `leo-product-pm-create-tracker-issue` | when authoring a tracker issue in two parts (engineer view, then agent context); tracker, key and... |
| skill | `leo-product-pm-email-practices` | when deciding product email strategy before any template is built - which emails to send, the... |
| skill | `leo-product-pm-idea-to-prd` | when a marketing or product idea (campaign, offer, pricing, new flow) has to become a spec and a... |
| skill | `leo-product-pm-plg` | when planning or reviewing product-led growth for a feature - design a PLG strategy from an issue,... |
| skill | `leo-product-pm-prd-to-tracker-work` | when a feature with a PRD page has to become or stay tracker work (milestones, macro issues,... |
| skill | `leo-product-pm-reviewer` | when reviewing PM output — PRD quality, tracker completeness, acceptance criteria clarity. Sidecar... |

Depends on: `leo-registry`

## `leo-qa`

Quality assurance skills: independent verification before completion, test architecture and layers, test suite auditing, QA sign-off gate before shipping.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-qa` | QA hand: independent verification before completion, test architecture and audits, journey walks,... |
| skill | `leo-qa-ci-failure-fixer` | when CI is failing on a PR or branch, or when reading the advisory CI results of a pushed commit,... |
| skill | `leo-qa-debug-bug-fix-verification` | when asked to fix or investigate a bug or failing test, to prove something exists, is still used or... |
| skill | `leo-qa-dependencies` | when you meet "the `<alias>` dependency" in the leo-qa plugin and need the module and skill or... |
| skill | `leo-qa-journey-walk` | when a feature with a purchase, redeem, sign-up, invite or transactional email is planned, finished... |
| skill | `leo-qa-sign-off` | when asked to sign off a PR before shipping to prod — independent QA verification that the change... |
| skill | `leo-qa-test-architecture-rules` | when writing, reviewing or restructuring tests - vitest, Playwright UI/e2e specs, spies and mocks,... |
| skill | `leo-qa-test-suite-audit` | when auditing or speeding up a test suite (strategy, CI speed, flaky tests, import-time slowness,... |

Depends on: `leo-registry`

## `leo-registry`

Registry and repo vocabulary: the alias table that binds every dependency alias to a plugin, the modules map, and the repo concepts and keys. Depends on nothing; every other plugin depends on it.

| Kind | Provides | Use when |
|---|---|---|
| skill | `leo-registry` | when you need to see how the modules (plugins) compose: what each provides and which modules it depends on; the alias table that binds every dependency alias to a plugin. |
| skill | `leo-registry-dependencies` | when you meet "the `<alias>` dependency" in the leo-registry plugin and need the module and skill or agent it stands for. |
| skill | `leo-registry-repo-concepts` | when a skill or agent names a repo-specific concept such as the base branch, tracker, error-monitoring tool or a policy key, or a key it needs is not defined in the repo's CLAUDE.md. |

Depends on: no other module.

## `leo-ctpo`

Orchestrator: sizes changes (tier S/M/L), routes and briefs work, coordinates code review; assigns issues to roles and keeps the repo orchestrator in sync.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-ctpo` | Tech Lead / EM for code changes in the main session (org-wide orchestrator). Sizes each change... |
| skill | `leo-ctpo-assign-issue` | when a set of issues or use-cases is owned by leo-ctpo: size each one, decide which role one layer... |
| skill | `leo-ctpo-dependencies` | when you meet "the `<alias>` dependency" in the leo-ctpo plugin and need the module and... |
| skill | `leo-ctpo-dependencies` | when you meet "the `<alias>` dependency" in the leo-ctpo plugin and need the module and skill or... |
| skill | `leo-ctpo-manager-onboard` | when the tech lead is stale (SessionStart says so), a repo's orchestrator changed, or Leo asks to... |

Depends on: `leo-registry`

## `leo-security`

Security verification skills: pre-launch security sweep, independent security sign-off gate before shipping.

| Kind | Provides | Use when |
|---|---|---|
| agent | `leo-security` | Security hand: independent security sweep and the security sign-off gate for a security-relevant... |
| skill | `leo-security-dependencies` | when you meet "the `<alias>` dependency" in the leo-security plugin and need the module and skill... |
| skill | `leo-security-pre-launch-sweep` | when a release or a security-relevant change needs a security sweep before ship: ownership checks,... |
| skill | `leo-security-sign-off` | when asked to sign off a PR or release for security before shipping to prod: independent... |

Depends on: `leo-registry`

## `leo-shared`

Shared rules and conventions that apply to every plugin: agent behavior rules, engineer roles, superpowers stand-ins, impersonating a role, dev servers, feature map, what's next.

| Kind | Provides | Use when |
|---|---|---|
| skill | `leo-shared-agent-behavior-rules` | when a request is ambiguous or large, when answering or reviewing in chat, spawning subagents,... |
| skill | `leo-shared-dependencies` | when you meet "the `<alias>` dependency" in the leo-shared plugin and need the module and... |
| skill | `leo-shared-dev-servers` | when starting the dev servers or Storybook for the current worktree, after checking the gitignored... |
| skill | `leo-shared-engineer-roles` | when the user asks about product engineer vs platform engineer roles, what each does, or how work... |
| skill | `leo-shared-feature-map` | when starting work in a repo and a feature map exists or is missing, before planning or briefing a... |
| skill | `leo-shared-impersonate-role` | when a lead agent must carry a role's work itself instead of spawning it, when a brief says to act... |
| skill | `leo-shared-routing` | when a lead (the orchestrator or a team hub) sizes a change (tier S, M, L), plans, routes or briefs the roles below it, runs a tier L plan, proposes an e2e run, waits on CI, or checks git, PR and worktree preconditions. |
| skill | `leo-shared-superpowers-stand-ins` | when planning, executing, reviewing or finishing a non-trivial change and the matching... |
| skill | `leo-shared-whats-next` | when asked what is next, where things stand, or for a progress bar ("pb"), reporting open PRs,... |

Depends on: `leo-registry`
