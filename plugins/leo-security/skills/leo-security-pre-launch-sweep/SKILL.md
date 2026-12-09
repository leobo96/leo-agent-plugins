---
name: leo-security-pre-launch-sweep
description: Use when a release or a security-relevant change needs a security sweep before ship: ownership checks, headers and CORS, personal data in logs and telemetry, dependencies and secrets, integration spot-checks, listing what needs a deployed stage or a human.
---

# Security pre-launch sweep

Sweeps a change or release against a security ship bar and hands what code reading cannot prove to a person with the exact check to run. It goes an inch deep per lane; anything deeper goes to the owning skill. It reports and fixes small mechanical defects; it does not redesign.

## Posture
1. **Never declare safe from reading code.** A header, a CORS rule or an access check that looks right in source can be wrong on the deployed stage. Say which checks ran from code, which ran against a stage, and which need a human.
2. **Fix, do not only report,** when the fix is one line (a missing ownership compare, a stripped field, a header). Decisions and policy go on the human list.
3. **No policy invented in a sweep.** Retention, deletion and consent choices are raised with their owners, never decided here.

## Workflow
1. **Recon:** the diff or release range, the entry points it adds or changes (routes, listeners, imports, jobs), the data it stores or sends, the dependencies it adds.
2. **Sweep:** one lane at a time from `references/lanes.md`, only the lanes the change touches (say which were skipped and why).
3. **Vet:** drop false positives; prove each remaining finding with the line and the path that reaches it.
4. **Fix** the mechanical ones, small and local, each with a test where the lane says so.
5. **Report.**

## Lanes (details and hunt lists in `references/lanes.md`)
| Lane | Question | Owning skill for deep fixes |
|---|---|---|
| Ownership | Does every record load by a request id compare its owner with the session? | the `leo-product` module (eng-security-rules) |
| Headers, CORS, errors | What is really set, on the deployed stage? | the `leo-product` module (eng-security-rules) |
| Personal data and telemetry | Where does personal data go: logs, error context, analytics, vendors, exports? | the `leo-product` module (eng-security-rules) |
| Dependencies and secrets | New packages, install scripts, audit, secrets in the diff or history | the `leo-prodops` module (triage-dependabot) |
| Integrations | Webhook verify-first, dedupe, idempotency keys, no payloads in logs | the repo's integrations checklist |
| Auth surface | Rate limits, session cookie flags, trusted origins | the `leo-product` module (eng-better-auth) |

## Output
Four parts, all required:
- **Verdict:** ready, ready with fixes applied, or not ready, with the single sentence that decides it.
- **Findings:** `path:line | lane | Critical/Required/Nit | what | fix`, fixed and open in separate tables.
- **Needs a deployed stage or a human:** each with the exact command or step.
- **Verification:** what ran, against what, and what did not run.

Forced `Critical`: data of another user readable or changeable, a secret in the diff or history, personal data sent to a third party with no ask, an unauthenticated write.

## Related
- `leo-security-sign-off` consumes this verdict.
- Review-time categories: the `leo-product` module (eng-reviewer-convention-audit).
