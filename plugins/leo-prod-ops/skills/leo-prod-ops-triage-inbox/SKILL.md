---
name: leo-prod-ops-triage-inbox
description: Use when asked to triage error monitoring, the support inbox and failing CI together, or "what's broken", "morning triage", "inbox triage", "check prod and CI". Ranks every item across the three sources, root-causes each one, then opens one draft umbrella PR with the fixes.
argument-hint: "[--since 7d]"
---

# Triage inbox

Dispatcher over three sources: error monitoring, the support inbox and CI. It ranks, investigates every row, then ends in one draft umbrella PR. The per-source skills do the root-causing and fixing. A source that is not authorized is listed as "unavailable" and skipped, never guessed.

Values: the repo's vocabulary keys `Error monitoring`, `Support inbox`, `Tracker`, `Base branch`, `Release branch`, `Issue language`. Any repo-specific query value comes from the repo's own working skill. Commands are in `references/triage-inbox-execution.md`.

## Run to completion
One run covers every step below for every row of every source, then ends with the closing ask-user and nothing else. Do not stop, summarize or ask between steps: not after the first source, not after the Sentry rows, not after a few support chats, not after an edit to a skill. Before the report, check this list and do whatever is still open: every ranked row has a root cause or "unclear, missing: <x>"; every support row of the narrowed pull (see the execution reference) is read in full, not a sample; every log-only, fixed and transient row is resolved in the monitor; every deferred row has a created or linked tracker issue; the umbrella PR exists when any row is a fix. A long pull that runs in the background is waited for, not skipped. Only a missing authorization, a prod apply or a customer reply is a stop, and each goes in the report with the exact next step.

## 1. Collect (read-only, no ask)
Pull the three sources in parallel, then hand off per row: error monitoring to `leo-prod-ops-prod-error-triage` and `leo-prod-ops-nonprod-error-triage`; support tickets to `leo-prod-ops-write-support-articles` when recurring, else a bug row; failing CI to the CI-failure fixing skill. See `references/triage-inbox-execution.md`.

## 2. Rank
One table, highest first: source, item, evidence, impact, class. Class is one of regression, outdated, flaky, unclear, log-only, support-question. Verify each claim with a read-only look before believing it.
- Same root cause across sources is one row; the same title with different ids is one row listing every id, "same root cause" only after comparing stack traces.
- Evidence that is search metadata only goes under "Unverified"; its class is a guess. Zero users plus an error-level log from our own code is `log-only`.
- Rank by prod user or revenue impact, then CI red on the base or release branch, then customer-reported, then non-prod errors.

## 3. Investigate every row
Every row gets a read-only root cause or an explicit "unclear, missing: <what>". Never stop after the top row, never ask which row is next, and never report a ranked table of guesses to ask "deepen?": the investigation of all rows runs to the end before the first report, without asking. Open each issue's events and stack traces (not the search list alone), read each support conversation in full, and read the emitting code. Titles, commit-history hits and search metadata are not a root cause. A non-prod row is investigated like a prod row. A support source whose CLI is missing is set up, not skipped: install it and sign in from the adapter skill (a token file the person already created is read through the redirect, never printed); only a missing token makes it "unavailable". Per row, in order: already fixed on the base or release branch; lifetime evidence of the issue itself; history of the same key in the log (an earlier fix with a gap is the usual cause of a repeat); the emitting code and its caller; existing tracker work, linked and not duplicated.

Every check a cause needs is run to the end, in the same run and without asking: reference data (catalog, rates), the customer's own records, history, logs, the day's commits, then a staging reproduction and a recompute of any moving number. A row is never resolved, deferred or filed on its title, its metadata or a guess, and an issue is a spec an engineer can start from. When a check cannot be completed, the issue ends with "Next concrete steps". The checks, their order and the issue contents are in `references/triage-inbox-execution.md`, section "Root-cause checks".

Each row ends as: fix (names files and the test layer), resolve (log-only), quarantine (flaky, with a tracker issue), defer (issue drafted and created, see step 5), answer the customer, or already fixed (names the commit).

## 4. Plan, then one umbrella PR
Show one table: row, root cause, evidence, action, tier. Ask the agent budget once. Ask for the go only for a tier L row, prod data, a schema or a persisted shape; a prod apply is always its own later go.

Then open ONE draft umbrella PR into the `Base branch` carrying every fix row, built in a temp worktree off the freshly fetched base. Sub-branches squash into it; sub-PRs never run CI. Rows that are resolve, defer, quarantine or customer replies go in the report, not in the PR. Execution rules: `references/triage-inbox-execution.md`.

## 5. Close the loop
Without asking: resolve every log-only, already-fixed and vendor-transient row in the error monitor, in the next release where the tool supports it (a regression reopens it, which is wanted), and write one tracker issue draft per deferred row in the `Issue language` with the repo's issue-authoring skill, then create it through the `Tracker` adapter when that is signed in (otherwise put the drafts in the report). Check the tracker for a duplicate first and link it instead of creating a second. Every issue the run creates is a sub-issue of one main (umbrella) issue for that triage, titled with the date (for example "Triage inbox 2026-12-11") in the `Issue language`: find it by title first, otherwise create it once, list the sub-issues and the rows resolved in the monitor in its description, and pass its key as the parent when creating each issue (the `Tracker` adapter's parent option). An existing issue that only gets a comment stays where it is. Customer replies, a prod apply and a human-only status stay out of this: a customer with a legal or cancellation signal goes to the person, with no draft sent; reply to customers and on the tracker after the fix is pushed, in the `Issue language`; never move an issue to the repo's human-only status.

## Report
Only after every row is investigated. Result first, the ranked table with root cause and outcome per row, the umbrella PR link, what is unverified. Right after opening the PR ask via ask-user whether it was reviewed before it goes ready, merges or is back-ported. Close with one ask-user, recommended first, only for a choice the autonomy rules in "Run to completion" do not cover. Where a recommended option exists and is inside those rules (resolve log-only rows, create or link tracker issues for deferred rows and for active bug tickets with no issue, investigate more rows), take it without asking and report what was done; the person's earlier answer to the same kind of question is the standing answer. Customer replies, a prod apply, a legal or cancellation signal, and anything that reaches the release branch still stop and ask.
