# Spec-driven development execution

Commands and invocation mechanics behind the `leo-product-eng-coder-spec-driven` policy. `SKILL.md` carries the rules; this file carries the how.

## Shell commands

**Never:**
- `code <path>` to open a worktree in a new VS Code window (2.7 GB each)
- `cd` — use `git -C <path>` or the package manager's directory flag instead
- `pkill` — kill by PID or port
- Destructive commands in the background — foreground only

**Allowed:**
- `git -C <path> <command>` for git operations in a specific directory
- `<package-manager> --directory <path> <command>` for package-manager commands
- `kill <pid>` or `kill $(lsof -t -i:<port>)` by PID or port

## Superpowers invocation

When `superpowers:test-driven-development`, `superpowers:systematic-debugging` or `superpowers:verification-before-completion` is listed (when not, use its stand-in in the `leo-constitution` module (superpowers-stand-ins) (`leo-composition-root` resolves it) (`leo-composition-root` resolves it)):

```bash
# Invoke the matching superpower skill
/hermes/skills/autonomous-ai-agents/<superpower-name>/SKILL.md
```

Also load the `leo-qa` module (debug-bug-fix-verification) for overrides. Without superpowers, the Red first and Checks sections in `SKILL.md` apply. On conflict, this skill's check commands and no-worktree rule win.

## Test execution

**Red first:** run each new test and see it fail for the stated reason before implementing; report the failure line. A test that passes before the implementation is vacuous: fix the fixture. (A Playwright spec is the exception: see UI specs.)

**E2E tests:** written to their planned score. Each e2e test has a class (core, extra, other) and a target from the plan. Core is 10/10 (one claim, visible outcome, role locators, no poll, hermetic). Split a test, don't stack assertions. Self-score every test with the `leo-qa` module (test-architecture-rules) before reporting.

**Flaky tests:** quarantine, owner and deadline rules are in the `leo-qa` module (test-architecture-rules); never mask a flake with retries.

## Git

**No git unless the brief asks for commits.** Never branch, push, open a PR, or touch the repo's Base, Integration or Release branch.

**When committing:** stage explicit paths only (the `leo-platform` module (git-flow-release) § Git safety), end each message with the attribution line the brief gives, and check afterwards:

```bash
git show --stat HEAD
```

**Post-push:** failures CI finds after the push are fixed in a second pass (the `leo-qa` module (ci-failure-fixer)).

## Simplify

Before the commit that finishes the work:

```bash
/simplify
```

Apply its fixes and report what was fixed and what was skipped, with the reason. Never run `/simplify` on code outside the brief's scope.
