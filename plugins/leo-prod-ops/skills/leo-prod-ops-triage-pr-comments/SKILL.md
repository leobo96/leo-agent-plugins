---
name: leo-prod-ops-triage-pr-comments
description: Use when asked to triage the human comments on the user's own PRs (open and merged) and on the linked tracker issues, fix what they raise in one umbrella PR, and reply on the PR and the tracker.
argument-hint: "[repo (default: current)] [--since 14d]"
---

# Triage comments on my PRs

Triage the comments left on the user's pull requests and on the tracker issues behind them. Reads are free; replies go out only after the fix is pushed.

## 1. Collect (read-only, no ask)
The user's PRs, open and merged; human comments only (issue comments, inline review comments, review bodies); tracker comments for the issue keys in those PRs and any link the user pastes. A tracker review link is a PR review: reply on the PR. Keep the comments not yet answered by the user after the commenter's last message. Commands: `references/triage-pr-comments-execution.md`.

## 2. Classify
Per comment: question, bug or regression, decision needed, nit, or already handled. Verify the claim in code or with a read-only run before believing it. Red CI or e2e is classed regression, outdated, flaky or unclear, with evidence.

## 3. Plan
One table: comment, author, class, proposed action. Ask the agent budget once and size the work (tier S, M, L). A product or UI decision goes to its owner, not to a code change.

## 4. Fix
All fixes of one triage go in ONE umbrella draft PR into the `Base branch` unless the user says otherwise, built in a temp worktree off the fetched base (check the current branch first). A push from another session to the umbrella is fast-forward only. Narrow checks; no e2e without consent.

## 5. Reply (after the push, not before)
On each PR thread: in the `Issue language`, tag the author, say what changed, the commit, and what stays unproven. On the tracker: comment on the issue (threaded when replying), mention the person with notify. Never move an issue to a human-only status; Done only when the work is finished.

## Report
Result first, per-comment outcome, PR link, unverified items. Close with one ask-user, recommended first.
