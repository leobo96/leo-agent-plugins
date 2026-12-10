---
name: leo-qa-test-suite-audit
description: Use when auditing or speeding up a test suite (strategy, CI speed, flaky tests, import-time slowness, scoring a large UI/e2e corpus), or when CI shows red UI/e2e specs after merges and the specs a merged change may have broken must be found.
---

# Test audit

Pick one mode, then read its file before doing anything; never work from memory.

| Mode | Use when | Read |
|---|---|---|
| Strategy | whole-repo testing strategy, CI speed, flakiness, load from many parallel agents | `references/strategy-mode.md` (method and report shape in `references/strategy/`) |
| Corpus | scoring and re-layering a large Playwright/UI test corpus | `references/corpus-mode.md` (briefs, rules and evidence in `references/corpus/`) |
| Corpus refresh | re-list, re-classify and republish a published e2e audit artifact | `references/corpus/refresh-audit-artifact.md` |
| Layer placement | checks sitting in a higher layer than needed (hooks, rules, tests that lint or the type checker could enforce) | `references/layer-placement-mode.md` |
| Import time | slow suite whose cost is module loading | `references/import-time-mode.md` |

Strategy usually comes first; layer placement, corpus and import-time are the deep dives it points at. For writing tests and picking layers, see `leo-qa-test-architecture-rules`.

## Standing rule
- **Test-base refactors (re-locating, splitting, re-layering, tightening matchers): run tests only when the wave is finished, once, as the final check, and never apply TDD.** No red-first step and no edit-run loop: the production code is the oracle and the tests are what changes. Gate edits with static checks (Biome, type check, context checker) and commit as you go; details in `references/corpus/optimal-process.md`.

- **Unattended corpus goal (no one answering, a Stop hook checking):** read `references/corpus/unattended-run.md` first; it defines done, what the run may do alone and the blocked-row record.

## Reference files
- Layer placement mode: `references/layer-placement-mode.md`
- Strategy mode: `references/strategy/audit-method.md`, `references/strategy/industry-landscape.md`, `references/strategy/report-structure.md`
- Corpus mode, process and rules: `references/corpus/optimal-process.md`, `references/corpus/unattended-run.md` (goal wording, standing grants, the cycle and the stop rule for a run nobody answers), `references/corpus/decision-rules.md`, `references/corpus/costs-and-sizing.md`, `references/corpus/first-run-evidence.md`, `references/corpus/audit-data-and-merge.md`
- Corpus mode, subagent briefs: `references/corpus/read-pass-brief.md`, `references/corpus/classifier-brief.md`, `references/corpus/apply-pass-brief.md`

## Also covers
- **E2E spec drift:** When CI shows red UI or e2e specs after merges: read `references/e2e-spec-drift.md`.

- **Authoring gate, low-value tests, flake fixes:** read `references/test-authoring-gate.md`.
