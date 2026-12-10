> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# leo-plugin Reorganization Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans. Steps use checkbox syntax.

**Goal:** Cut the repo's navigation and install cost without changing behavior: smaller README, one eval convention, no transient files, merged overlapping skills, grouped hooks, no `leo-` stutter.

**Architecture:** Eight independent PRs off `main` (base 7a72b8f), ordered low to high risk. Each PR keeps `tests/run.sh` green. Renames go through `plugins/leo/bin/leo-renames.tsv` and `leo-apply-renames.py`.

**Tech Stack:** bash, python3, markdown, `tests/run.sh`, `tests/eval-plannix.sh`.

**Spec:** the audit in this conversation (2026-12-01, origin/main 7a72b8f).

## Global Constraints
- One PR per task, draft, base `main`; explicit `git add` paths, no stash.
- `bash tests/run.sh` passes before every commit. Never claim done without it.
- `leo` never names a `leo-plannix` skill (test-enforced).
- Every rename adds a row to `plugins/leo/bin/leo-renames.tsv`.
- Worktrees under `<repo>/.claude/worktrees/<name>`. Pending edits in `px-memory` worktree are untouched.

## Review Focus
- A moved eval dir that `tests/eval-plannix.sh` or `tests/run.sh` still points at (stale path).
- A merged skill whose old name is still referenced by agents' `skills:` preload lists.
- A hook moved into a subfolder that `hooks.json` still references by the old path.
- README links or `docs/enforcement.md` entries pointing at moved files.
- A merged skill whose description no longer triggers on a phrase the old ones did.

---

### Task 1: README split (item 1)
**Files:** Modify `README.md`; Create `CHANGELOG.md`, `docs/layout.md`, `docs/repo-values.md`, `docs/settings.md`
**Produces:** README <= 3 KB: purpose, install, link list. Skill list becomes generated (see Task 8 index).
- [ ] Move the layer table to `docs/layout.md`, the `## Orchestrator` keys table to `docs/repo-values.md`, the Settings bullet to `docs/settings.md`, "Migration (0.2.0)" to `CHANGELOG.md`; delete "Moved from `~/.claude`" history.
- [ ] Run: `wc -c README.md` Expected: < 3072.
- [ ] Run: `bash tests/run.sh` Expected: PASS (fix any test that greps README).

### Task 2: Transient files out (item 3)
**Files:** Delete `pilot/`, `docs/audit-2026-11-30-skills-stress-test.md`, `docs/plan-plugin-subfolder.md`, `docs/personal-import/`, `docs/coverage/`
- [ ] Run `grep -rn "pilot/\|personal-import\|docs/coverage" tests plugins README.md` and fix every hit.
- [ ] Delete via `git rm`; history keeps them.
- [ ] `bash tests/run.sh` Expected: PASS.

### Task 3: One eval convention (item 2)
**Files:** Move root `evals/*` into `plugins/leo/evals/` or `plugins/leo-plannix/evals/` by owning plugin; Modify `tests/run.sh`, `tests/eval-plannix.sh`
- [ ] Decision gate: ask Leo whether the 1,542 files in `plugins/leo/evals` ship in the installed plugin. If not, move both plugins' evals to root `evals/<plugin>/` and update the two test scripts.
- [ ] Run `bash tests/run.sh` and `bash tests/eval-plannix.sh` Expected: PASS, same case counts as before (record counts first).

### Task 4: bin split (item 6)
**Files:** Move `leo-enforcement-map.py`, `leo-apply-renames.py`, `leo-renames.tsv` to root `scripts/`; Modify `tests/run.sh`, `docs/enforcement.md`, README references
- [ ] `grep -rn "leo-enforcement-map\|leo-apply-renames\|leo-renames.tsv"` and update every path.
- [ ] `bash tests/run.sh` Expected: PASS (it regenerates and diffs the enforcement map).

### Task 5: Hook grouping (item 7)
**Files:** Move hooks into `hooks/guards/`, `hooks/checks/`, `hooks/reports/`; keep `hooks/hooks.json`, `leo-lib.sh`, `leo-load-core.sh`
- [ ] Map each of the 27 files to a folder by its `leo-guard-*`/`leo-check-*`/`leo-report-*` prefix; update `hooks.json` commands and `leo-lib.sh` sourcing paths.
- [ ] `bash tests/run.sh` Expected: PASS; start a session in a scratch repo and confirm the SessionStart hook still fires.
- [ ] Move `leo-guard-aws-stripe-destructive.sh` and `leo-guard-tracker-status.sh` to `leo-plannix` only if reading them shows Plannix-only values; otherwise leave.

### Task 6: Generic vs Plannix git skills (item 4)
**Files:** Read first: `leo-{promote,hotfix,backport,preflight}` vs `leo-px-{promote,hotfix-to-staging,backport-staging-dev,preflight}`
- [ ] Report per pair: shared steps, Plannix-only values. Wait for Leo's go on the result.
- [ ] If overlap: keep the generic skill; make the `px` skill a short override that names the generic one and only lists Plannix values. Update evals (`leo-prod-ops-hotfix`).
- [ ] `bash tests/run.sh && bash tests/eval-plannix.sh` Expected: PASS.

### Task 7: Skill merges (item 5)
**Files:** Create `leo-leo-design/`, `leo-qa-test-suite-audit/`, extend `leo-platform-git-flow-release/` with `references/`; delete merged dirs; Modify agents' `skills:` lists, `leo-constitution-superpowers-stand-ins`, `docs/enforcement.md`
- [ ] Design: merge `leo-product-design-reviewer-critique-review`, `leo-product-design-reviewer-critique-review`, `leo-product-design-reviewer-critique-review`; description must keep every old trigger phrase.
- [ ] Test audit: merge `leo-qa-test-suite-audit`, `leo-qa-test-suite-audit`, `leo-qa-test-suite-audit`.
- [ ] Git: fold `leo-platform-retarget-branch`, `leo-platform-retarget-branch`, `leo-dev-ex-repo-declutter-cleanup` as `references/` procedures. Keep user-invoked slash names working through thin stubs if needed.
- [ ] Add rename rows; run `python3 plugins/leo/bin/leo-apply-renames.py <repo> --dry-run`.
- [ ] `bash tests/run.sh` Expected: PASS; frontmatter size limits from `docs/contributing/skill-skeletons.md` hold.

### Task 8: Drop `leo-` prefix (item 8)
**Files:** every `skills/leo-*` dir, agent preload lists, `leo-renames.tsv`, evals, docs
- [ ] Do last, after Task 7, in one mechanical PR: rename dirs and frontmatter `name`, add a row per skill to the ledger, run `leo-apply-renames.py`.
- [ ] Decision gate: confirm Leo accepts `/leo:pre-pr` style names and the `leo-px-` to `px-` change in `leo-plannix`.
- [ ] `bash tests/run.sh && bash tests/eval-plannix.sh` Expected: PASS.

## Cost
Tasks 1, 2, 4: about 30 min each. Task 3: 1 hour. Task 5: 1 hour. Task 6: 1 hour plus review. Task 7: half a day. Task 8: 2 hours, mechanical. Total about 2 days.
