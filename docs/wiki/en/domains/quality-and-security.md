# Quality and security

Two independent checkers outside the product team verify a change before it ships. QA sign-off blocks the ship; security sign-off is advisory and runs after QA for security-relevant changes.

## What it does

The team that builds a change does not get to declare it safe. QA checks that the change is tested, verified and releasable, and also owns how tests are written and how failing CI is fixed. Security checks who owns each record, personal data in logs, headers, dependencies and secrets. Both are separate role modules that depend only on the registry, so neither knows the product team. Their gates are the independence case of the two transports: fresh session or spawn, never impersonated by whoever produced or repaired the work.

## How it is built

QA has seven skills, named `leo-qa-` plus the job, and security has two, named `leo-security-` plus the job:

| Job | What it covers |
|---|---|
| QA sign-off | Independent verification before production; blocks the ship until signed |
| Test architecture rules | Choosing the test layer, mocks and spies, Playwright and vitest rules |
| Test suite audit | Strategy, CI speed, flaky tests, scoring a large UI and end-to-end corpus |
| CI failure fixer | Diagnosing each failing shard in parallel, fixing only new failures, verifying on CI |
| Debug, bug fix, verification | Investigating a bug, proving a claim, verifying before saying "done" |
| Journey walk | Walking every persona from each entry point on a deployed stage |
| Pre-launch sweep | Whole-app UX sweep before launch: accessibility, performance, mobile, forms, states, theming |
| Security sign-off | An advisory pass or block after QA |
| Security pre-launch sweep | Ownership, headers and CORS, personal data, dependencies and secrets |

The pre-launch sweep lives in QA, run as a lane of the QA agent reached through the launch-readiness alias. Writing secure code is the engineer's job, so the security coding rules live in the product team. Verifying it is security's job.

## Flows

### Before shipping a tier M or L change
1. QA signs off.
2. If auth, ownership, personal data, headers, integrations or dependencies changed, security signs off too.
3. The tech lead checks both verdicts before reaching platform to ship; the gates resolve to the QA and security agents, not to their skills.

### Red CI
The CI failure fixer reads the failing jobs for the exact commit through a script, so a failed query is never read as green. It fixes only new failures and waits for CI to confirm.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-qa/skills/` and `plugins/leo-security/skills/`: the nine skills
- `plugins/leo-qa/skills/leo-qa-ci-failure-fixer/scripts/leo-ci-failures.py`: the CI reader
- `plugins/leo-qa/evals/` and `plugins/leo-security/evals/`: trigger cases
