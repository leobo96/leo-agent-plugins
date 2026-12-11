---
name: leo-prod-ops-triage-inbox
description: Use when asked to triage error monitoring, the support inbox and failing CI together, or "what's broken", "morning triage", "inbox triage", "check prod and CI". Ranks every item across the three sources, root-causes each one, then writes a report and files one tracker parent issue with a sub-issue per row and a global plan. Never implements.
argument-hint: "[--since 7d]"
---

# Triage inbox

Dispatcher over three sources: error monitoring, the support inbox and CI. It ranks, investigates every row, then ends in a report and a tracker issue tree. It stops there: no worktree, no code edit, no branch, no PR. The per-source skills do the root-causing; a later, separate run implements from the issues. A source that is not authorized is listed as "unavailable" and skipped, never guessed.

Values: the repo's vocabulary keys `Error monitoring`, `Support inbox`, `Tracker`, `Tracker key`, `Base branch`, `Release branch`, `Issue language`. Any repo-specific query value comes from the repo's own working skill. Commands are in `references/triage-inbox-execution.md`.

## 1. Collect (read-only, no ask)
Pull the three sources in parallel, then hand off per row: error monitoring to `leo-prod-ops-prod-error-triage` and `leo-prod-ops-nonprod-error-triage`; support tickets to `leo-prod-ops-write-support-articles` when recurring, else a bug row; failing CI to the CI-failure fixing skill. See `references/triage-inbox-execution.md`.

## 2. Rank
One table, highest first: source, item, evidence, impact, class. Class is one of regression, outdated, flaky, unclear, log-only, support-question. Verify each claim with a read-only look before believing it.
- Same root cause across sources is one row; the same title with different ids is one row listing every id, "same root cause" only after comparing stack traces.
- Evidence that is search metadata only goes under "Unverified"; its class is a guess. Zero users plus an error-level log from our own code is `log-only`.
- Rank by prod user or revenue impact, then CI red on the base or release branch, then customer-reported, then non-prod errors.

## 3. Investigate every row
Every row gets a read-only root cause or an explicit "unclear, missing: <what>". Never stop after the top row and never ask which row is next. Per row, in order: already fixed on the base or release branch; lifetime evidence of the issue itself; history of the same key in the log (an earlier fix with a gap is the usual cause of a repeat); the emitting code and its caller; existing tracker work, linked and not duplicated.

Each row ends as: fix (names files and the test layer), resolve (log-only), quarantine (flaky, with a tracker issue), defer (issue proposed via ask-user), answer the customer, or already fixed (names the commit).

## 4. Report
Write one report from the investigation, in the `Issue language`: the ranked table with root cause, evidence and outcome per row, what is unverified, what was skipped as unavailable. Save it as a tracker document linked to the parent issue (a comment on the parent when the tracker has no documents). Inline everything: no local paths in it.

## 5. File the issues (the only write)
Load the `tracker` dependency and follow `leo-product-pm-create-tracker-issue` for every issue. Check for existing issues first (monitor id, message, spec name) and link or update them instead of duplicating.
- **Parent issue:** one per run, titled for the outcome ("Fix what broke in prod, support and CI on <date>"). Visible part: TL;DR, the children by key, the report link. Its agent block holds the **global plan**: fix order, dependencies between rows, what can run in parallel, rows that need a prod go or a schema step, the suggested tier and agent route per row, the checks to run at the end.
- **One sub-issue per row** whose outcome is fix, quarantine or defer. Resolve (log-only), answer-the-customer and already-fixed rows are listed in the report, not filed, unless a reply or resolution is still owed.
- **Each sub-issue is enriched as a spec**, so an implementer needs no re-investigation. Visible part: the problem (who is hit, what they see), the impact numbers, yes/no acceptance criteria. Agent block: root cause with `file:line`, emitting code and caller, the evidence (issue ids, run ids, stack-trace excerpt, ticket ids without personal data), the fix approach, files to touch, test layer, risks and edge cases, the prior fix in the log if any, and the checks that prove it.
- Priority from the rank; team, project and assignee from the parent; labels for the class. Never move an issue to a human-only status.

## 6. Stop
Do not implement. Do not open a worktree, branch or PR. Do not resolve monitor issues or reply to customers: list those as "to do after the fix" in the report and the parent's agent block. Implementation starts only from a new instruction that names the parent issue.

## Chat output
Result first: the parent issue link, the report link, the ranked table with root cause and outcome per row, the sub-issue keys, what is unverified. Close with one ask-user, recommended first: start implementing from the parent issue, adjust the plan, or stop.
