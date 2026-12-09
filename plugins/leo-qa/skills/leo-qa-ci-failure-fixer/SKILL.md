---
name: leo-qa-ci-failure-fixer
description: Use when CI is failing on a PR or branch, or when reading the advisory CI results of a pushed commit, diagnosing each failing shard in parallel, fixing only new failures and verifying on CI only. Argument `watch` only watches the running CI.
argument-hint: '[watch]'
---

# Fix CI (autonomous, parallel, second pass)

Diagnose and fix red CI in this repo without supervision. Root-cause every failure; never paper over it. Announce: "Using leo-qa-ci-failure-fixer to diagnose and fix the failing checks."

This file is the policy: what must be true when the run ends. The mechanics live in `references/`.

**Argument `watch`:** do not diagnose or fix; follow `references/watch.md` and stop.

## Rules
- **Tests are advisory** unless `CI wait policy` is `wait`. By default no advisory UI or e2e suite blocks a merge (a required PR check still does), and a push never waits for UI tests. Fixes for what CI finds land as a second pass after the push.
- **Fix only new failures.** A failure that is already red on the base branch is known: report its count, do not fix it here.
- **Verification is CI-only.** Never run anything on the forbidden-runs list in the spec driven coding -> Checks, and never a local production build or a long local suite to reproduce a CI failure (a full local build once orphaned turbopack workers and ballooned to 25 GB RAM). Push and read CI back instead.
- **Locally allowed, one after another, in the foreground, under a strict `timeout`:**
  - the failing test file, through the repo's `Related-test command` narrowed to that file (e.g. `pnpm -C <package dir> exec vitest run <file>`)
  - the package type check (`Typecheck command`), filtered to the package (never the unfiltered root check)
- **Failing UI specs are not rerun by the fix-ci subagents or the coordinator.** They report "rerun proposed: <specs or context>"; the orchestrator may run it only through its consented proposal (`leo-qa-test-architecture-rules` -> E2E runs). A local run on a dev server cannot prove a fix for a failure that only appears on the deployed build; say so, and let CI be the check.

## Where CI runs what
- **PR gate** (the repo's PR-gate workflow, found under `.github/workflows`; non-draft PRs to the base branch or integration branch, drafts never run it): static checks (lint, custom lint plugins on changed files), types, unit tests of affected packages, a bundle check when backend packages changed, and an aggregate job. **No UI tests.** It may have a `workflow_dispatch` with a `base` input (never a standalone re-verify of a fix; a push is): `gh workflow run <pr-gate workflow> --ref <branch> -f base=<base branch>`.
- **UI suite:** the repo's post-push workflow after pushes to the base and integration branches (and nightly), and its post-deploy UI workflow after deploys (both found under `.github/workflows`). Both advisory.
- **API regression and other post-deploy jobs:** the repo's post-deploy workflow.

## Output
Finish with a compact table, one row per shard:

| Shard | New or known | Root cause | Files changed | CI status |
|---|---|---|---|---|

## Guardrails
- **Root cause, not suppression.** Never `--no-verify`, never delete or skip a test to make CI pass, never add a silent-pass guard (`leo-qa-test-architecture-rules`, plus the repo's own test rules). A flaky test is quarantined or fixed per `leo-qa-test-architecture-rules` → Flaky tests.
- **Check scope before pushing.** Print staged files; unstage unrelated files and commits, push only the in-scope ones, and report what was left out.
- **Commit locally, ask before the push.** Show the diff stat and the in-scope commit list, then ask once via ask-user before `git push`. The user's saved preferences may waive the ask (the `owner-preferences` dependency); an own feature branch still gets `--force-with-lease` only, never a bare force-push.
- **Don't "fix" the intentional.** Leave what the repo's CLAUDE.md marks as intentional.
- **Handler files aren't unit-tested.** If a test targets a Lambda handler file, fix the underlying domain service or repo instead (`leo-qa-test-architecture-rules` → Don't test wiring).
- **Subagents never edit files or run builds or tests.** They return diffs and explanations only; the coordinator is the sole writer.
- **One background watch per run.** Never a polling loop, never `gh pr checks --watch` plus parallel `gh run list/view` polls; read job logs once at completion. After a 403, check `gh api rate_limit` and wait until `reset` instead of retrying.
- **Post-push cancels itself.** `cancel-in-progress` means a later push to the base branch cancels the earlier run: watch the run for the current branch head, and treat `cancelled` as superseded, not failed.
- **A run that skips the suite never shares a cancel-in-progress group with runs that execute it.** Give back-port merges (and docs-only pushes) their own concurrency group suffix, or a cheap skipped run cancels the real run it replaces.
- **A new workflow file cannot be dispatched until it is on the default branch,** and `workflow_dispatch` inputs are also read from it (422). Dispatch an existing default-branch orchestrator at the branch ref and gate branch-only jobs on `event_name`.
- **Never leave a watch or polling process running when you finish.** If a run is still in progress at the end, report the in-progress state.
- **No targeted CI.** Do not dispatch or label a targeted UI run (`leo-qa-test-architecture-rules` -> E2E runs).

## Execution
- `references/ci-diagnosis-execution.md`: the second pass for a pushed commit, the failing-job lookup (the `scripts/leo-ci-failures.py` helper and its flags), the fan-out mandate, the coordinator merge, the targeted verification and the push.
- `references/triage-sweep.md`: the triage sweep for when no single target was named.
- `references/watch.md`: the watch-only run.
