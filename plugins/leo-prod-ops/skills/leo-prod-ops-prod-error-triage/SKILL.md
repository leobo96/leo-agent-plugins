---
name: leo-prod-ops-prod-error-triage
description: Use when triaging unresolved PROD error-monitoring issues (ranked by user and revenue impact), or when findings (triage, audit, review) need root-causing and one umbrella PR with one sub-PR per fix, planning first and building only after the user says yes.
argument-hint: "[error-monitoring issue ids, or empty = the findings in this conversation]"
---

# Triage prod error-monitoring issues, then plan fixes (umbrella PR)

see `references/triage-sentry-prod-execution.md`.

Input = `$ARGUMENTS` if given, else the findings already in this conversation (e.g. an error-monitoring triage output, an audit, a review). If there are none, list the unresolved error-monitoring issues of every `Prod environments` entry (`references/triage-errors.md`, prod scope; non-prod is `leo-prod-ops-nonprod-error-triage`) for the last 30 days and use those. **Read-only until the user approves** — no branch, worktree, PR, or code.

Umbrella rule: multi-PR work that deploys independently gets one umbrella PR into the Base branch plus sub-PRs. "Ship" on a sub-PR = squash it into the umbrella, with no back-port (when the repo's vocabulary sets an Integration branch). PRs that must deploy in order get `HOLD` and target the Base branch directly.

## Steps

see `references/triage-sentry-prod-execution.md`.

## Output

Findings per cluster (one line each, from the investigation), the TL;DR table, the plan path, then the ask-user. No per-issue essays in chat — the plan file holds the detail.

## Also covers

- **Triage error-monitoring issues:** When listing and categorizing unresolved error-monitoring issues: read `references/triage-errors.md`.
- **Error-monitoring tool specifics:** When the triage needs the tool's query and field details: read the triage notes of the `error-monitor` dependency's adapter (load it first).
