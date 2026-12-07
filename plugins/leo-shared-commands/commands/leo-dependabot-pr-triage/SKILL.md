---
name: leo-dependabot-pr-triage
description: Use when asked to triage open Dependabot PRs, giving one verdict per PR (READY, NEEDS-WORK or BLOCK) from the manifest diff, pin leaks, hazard packages and CI by head SHA. Report-only; needs `Base branch` and `Package manager`.
argument-hint: "[PR numbers, or empty = every open Dependabot PR]"
disable-model-invocation: true
---

# Triage Dependabot PRs

see `references/triage-dependabot-execution.md`.

Print one verdict per open Dependabot PR. `$ARGUMENTS` = PR numbers, or empty for all. **Report-only:** never merge, approve, close, rebase, push or post `@dependabot` comments. Each row ends with ONE suggested command, printed and not run.

Values: the repo's `## Orchestrator` keys (`leo-repo-concepts`): `Base branch`, `Integration branch` (Dependabot may target it; use it as `<target>` when set, else the Base branch), `Package manager`. The repo slug comes from `gh repo view --json nameWithOwner`.

## Guard rails

see `references/triage-dependabot-execution.md`.

## Steps

see `references/triage-dependabot-execution.md`.

## Output

First line `N PRs: x READY, y NEEDS-WORK, z BLOCK`, then one table, BLOCK rows first: `PR | Verdict | Deciding reason | Suggested command (not run)`. Under it, per PR, at most 5 bullets (leaks with the quoted pin reason, hazards, drift, the CI matrix). End with the single highest-value next action.