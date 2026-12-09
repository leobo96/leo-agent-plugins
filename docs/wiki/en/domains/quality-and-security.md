# Quality and security

Two independent checkers outside the product team verify a change before it ships. QA sign-off blocks the ship; security sign-off is advisory and runs after QA for security-relevant changes.

## What it does

The team that builds a change does not get to declare it safe. QA checks that the change is tested, verified and releasable, and also owns how tests are written and how failing CI is fixed. Security checks who owns each record, personal data in logs, headers, dependencies and secrets. Both are separate plugins that depend only on the shared rules, so neither knows the product team.

## How it is built

QA has six skills, named `leo-qa-` plus the job, and security has two, named `leo-security-` plus the job:

| Job | What it covers |
|---|---|
| QA sign-off | Independent verification before production; blocks the ship until signed |
| Test architecture rules | Choosing the test layer, mocks and spies, Playwright and vitest rules |
| Test suite audit | Strategy, CI speed, flaky tests, scoring a large UI and end-to-end corpus |
| CI failure fixer | Diagnosing each failing shard in parallel, fixing only new failures, verifying on CI |
| Debug, bug fix, verification | Investigating a bug, proving a claim, verifying before saying "done" |
| Journey walk | Walking every persona from each entry point on a deployed stage |
| Security sign-off | An advisory pass or block after QA |
| Security pre-launch sweep | Ownership, headers and CORS, personal data, dependencies and secrets |

The frontend pre-launch sweep (accessibility, performance, mobile, forms, states, theming) lives in the product team, next to the rules it checks; QA runs it when the manager's brief names it. Writing secure code is the engineer's job, so the security coding rules live in the product team. Verifying it is security's job.

## Flows

### Before shipping a tier M or L change
1. QA signs off.
2. If auth, ownership, personal data, headers, integrations or dependencies changed, security signs off too.
3. Ship checks both verdicts. It does not know the QA and security skills: the manager names them in the brief, and if they are missing it skips the check and says so.

### Red CI
The CI failure fixer reads the failing jobs for the exact commit through a script, so a failed query is never read as green. It fixes only new failures and waits for CI to confirm.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-qa/skills/` and `plugins/leo-security/skills/`: the nine skills
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py`: the CI reader
- `plugins/leo-qa/evals/` and `plugins/leo-security/evals/`: trigger cases
