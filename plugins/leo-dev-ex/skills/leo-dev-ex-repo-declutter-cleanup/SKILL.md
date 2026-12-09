---
name: leo-dev-ex-repo-declutter-cleanup
description: Use when auditing repo-plus-setup hygiene — scouts find, the developer picks, edits land in small verified batches, everything outward goes through a draft PR.
---
# Declutter

## 0. Scope first

The request rarely names a target ("go wild" still doesn't). Before any investigation, ask via ask-user (multiSelect) which areas, each with a time/cost estimate. Skip the rest.

| Area | Cost | Output |
|---|---|---|
| Branches + worktrees | ~10 min | deletions (landed only) |
| Dead code + deps | 1–3 h | draft PR |
| Stale comments | 1–2 h | same or 2nd draft PR |
| Claude setup + memory | ~30 min | proposals → approval → apply |

## Dry-run before any deletion

Before deleting a branch, worktree or file, or writing a backup, list every item with its proof (landed, backup target) and delete nothing. Show the list, then ask once via ask-user to apply it. Delete only what was shown and approved; anything unlanded is backed up first (`references/delete-and-backup.md`).

## 1. Branches

see `references/declutter-execution.md`.

## 2. Scout in parallel (read-only)

see `references/declutter-execution.md`.

## 3. Edit in batches — one commit each, the repo's Typecheck command (forced past the cache, scope per `Typecheck policy`) green before each

see `references/declutter-execution.md`.

Open one draft PR with deliberately-skipped items listed; land via the user-invoked the shipping (it cannot be loaded as a skill).

## 4. Setup + memory — propose, then apply on approval

see `references/declutter-execution.md`.

## Traps

see `references/declutter-execution.md`.

## Report

TL;DR table, one row per picked area (before → after; branches/setup rows show counts, not PRs), then: PR links, what was deliberately left, open questions, one `Next:`.

## Also covers

- **Prune landed branches and worktrees:** When auditing local branches and worktrees for cleanup: read `references/prune-landed-branches.md`.
- **Classify branches (the proof ladder):** When judging whether a branch landed: read `references/classify.md`.
- **Delete and back up:** When deleting the landed set, or backing up unlanded work that goes anyway: read `references/delete-and-backup.md`.
- **Report:** When writing the cleanup report, the only allowed format: read `references/report.md`.
