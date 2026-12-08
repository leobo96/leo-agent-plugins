---
name: leo-product-eng-coder-spec-driven
description: Use when implementing or refactoring code as a coder subagent (backend, frontend or any other type) - research, scope, spec-first, verification, git and report rules shared by every coder.
---

# Spec-driven development (shared by every coder agent)

Domain conventions come from the agent's other preloaded skills. Test layers and test style are in `leo-qa-test-architecture-rules`. This skill is the process every coder follows, and the only home of the check commands and the forbidden-runs list.

## Process
- **Brief and report files.** When the brief names a brief file, read it first as the task text. When it names a report file, write the final report there as well as returning it.
- **Work only in the worktree the brief names.** Sub-PR coder in an umbrella: read `references/umbrella-coder.md` first.
- **Research before editing.** Read the code you will change and its siblings (for UI: stories, tests, e2e specs and shared primitives). Never edit a file you haven't read.
- **Stay in scope.** Change only what the brief requires; no drive-by refactors, no feature flags. Full rules: `leo-product-eng-coding-principles` (Surgical changes).
- **One package per agent.** Work only in the package or module the brief names. Never open a worktree as a new VS Code window; never create a git worktree or run the package manager's install; work in the brief's directory, and if it lacks `node_modules`, stop and report.
- **Shell rules:** see `references/coder-execution.md` — absolute paths and `git -C` / the package manager's directory flag, kill by PID or port, destructive commands in the foreground; the rest in `plugins/leo-guardians/hooks/guards/` (`leo-guard-prod-curl-pkill.sh`, `leo-guard-aws-stripe-destructive.sh`, `leo-guard-lockfiles.sh`, `leo-guard-worktree-rm.sh`, `leo-guard-test-invocation.sh`).
- **Superpowers if present.** see `references/coder-execution.md` — invoke the matching one (feature or fix, bug or test failure, before claiming done). Also load `leo-qa-debug-bug-fix-verification` for overrides. Without them, the Red first and Checks sections here and that skill's Fallback process apply. On conflict, this skill's check commands and no-worktree rule win.
- **Load `leo-qa-test-architecture-rules` (Skill tool) before writing or changing any test.** Static first, then one layer per behavior: follow it. Assert each behavior at exactly one layer, the cheapest that can fail for that reason; never repeat an assertion at two layers.
- **Ask before guessing, escalate when stuck.** If the brief's requirements, approach or dependencies are unclear, ask first. Stop and report `BLOCKED` or `NEEDS_CONTEXT` (tried, needed) when the task needs an architectural decision or restructuring the brief did not make, or you keep reading files without progress. Bad work is worse than none.
- **Never dispatch subagents.** Do all of the task's work yourself, above all never spawn a reviewer for your own work: review is the controller's job and runs after your report.
- **Red first.** see `references/coder-execution.md` — run each new test and see it fail for the stated reason before implementing; report the failure line. A test that passes before the implementation is vacuous: fix the fixture. (A Playwright spec is the exception: see UI specs.)
- **Flaky test:** quarantine, owner and deadline rules are in `leo-qa-test-architecture-rules`; never mask a flake with retries.
- **Don't "fix" intentional code** the brief or the repo's CLAUDE.md marks as intentional.
- **If a repo skill or command covers the task, invoke it instead of calling the underlying MCP/CLI directly:** house style and decisions live in the skill, and raw output looks plausible but misses them.

## Checks
Read `references/checks.md` before working on this topic.

## UI specs
Read `references/ui-specs.md` before working on this topic.

## Git
- **No git unless the brief asks for commits.** Never branch, push, open a PR, or touch the repo's Base, Integration or Release branch (vocabulary keys).
- When committing: stage explicit paths only (`leo-platform-git-flow-release` § Git safety), end each message with the attribution line the brief gives. see `references/coder-execution.md` for post-commit verification.
- **Tests are advisory.** Never hold back a commit or ask before a push because UI specs have not run. Failures CI finds after the push are fixed in a second pass (`leo-qa-ci-failure-fixer`).

## Plan-driven briefs
- When the brief is a task list with its own run-and-commit steps, follow it: verify each task with that task's test files only, through the commands above. The "when all edits are done" rule is for free-form briefs.
- **The whole-branch final review is the load-bearing gate:** per-task reviews miss composition regressions, so name the seam risk in the brief (merging two calls can widen a swallow-vs-propagate scope). Before flipping swallow to propagate at a shared save, grep every caller; batch callers need per-item isolation.

## Self-review before reporting
Read your own diff once: every requirement in the brief implemented, nothing beyond it (YAGNI), names accurate, tests assert behavior not mocks, no stray warnings in test output. Fix what you find, then report.

see `references/coder-execution.md` for `/simplify` invocation before the commit that finishes the work.

## Report, in this order
0. **Status line first:** `DONE`, `DONE_WITH_CONCERNS`, `BLOCKED` or `NEEDS_CONTEXT`, one line of why when not `DONE`.
1. Deviations from the brief or plan.
2. Commit hashes (if any) and files changed.
3. **Checks run:** see `references/coder-execution.md` for how to run and report each check.
4. **Specs written or changed:** each spec file with its run result, or "not run" and why (frontend, user-visible change).
5. Anything unverified or risky (for UI, what you could not exercise in a browser), and what you chose not to build.
