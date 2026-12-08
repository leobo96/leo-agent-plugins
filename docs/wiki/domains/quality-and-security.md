# Quality and security sign-off (leo-qa, leo-security)

**TL;DR:** two independent pillars outside the product team verify a change before it ships: QA sign-off blocks the ship, security sign-off is advisory and runs after QA for security-relevant changes.

## What it does

The team that builds a change does not get to declare it safe. QA checks that the change is tested, verified and releasable; it also owns how tests are written and how failing CI is fixed. Security checks ownership of records, personal data in logs, headers, dependencies and secrets. Both are separate plugins so neither depends on the product team.

## How it is built

| Skill | Purpose |
|---|---|
| `leo-qa-sign-off` | independent verification before prod; blocks ship until signed |
| `leo-qa-test-architecture-rules` | choosing the test layer, mocks and spies, Playwright and vitest rules |
| `leo-qa-test-suite-audit` | strategy, CI speed, flaky tests, scoring a large UI and e2e corpus |
| `leo-qa-ci-failure-fixer` | diagnose each failing shard in parallel, fix only new failures, verify on CI |
| `leo-qa-debug-bug-fix-verification` | investigate a bug, prove a claim, verify before saying "done" |
| `leo-qa-journey-walk` | walk every persona from each entry point on a deployed stage |
| `leo-qa-pre-launch-sweep` | accessibility, performance, mobile, forms, states, theming before launch |
| `leo-security-sign-off` | advisory PASS/BLOCK gate after QA |
| `leo-security-pre-launch-sweep` | ownership, headers and CORS, personal data, dependencies and secrets |

Writing secure code is a coder's job, so the rules (`leo-product-eng-security-rules`) live in the product team; verifying it is security's job.

## Flows

**Before ship (tier M or L):** `leo-qa-sign-off` → if auth, ownership, personal data, headers, integrations or dependencies changed, `leo-security-sign-off` → `leo-platform-ship` checks both verdicts.

**Red CI:** `leo-qa-ci-failure-fixer` reads the failing jobs for the exact commit SHA (a script, so a failed query is never read as green), fixes only new failures and waits for CI.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-qa/skills/` (7 skills), `plugins/leo-security/skills/` (2 skills)
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py`
- `plugins/*/evals/`: fires and skips cases
