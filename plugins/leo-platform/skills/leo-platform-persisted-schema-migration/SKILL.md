---
name: leo-platform-persisted-schema-migration
description: Use when changing a persisted row's stored shape or renaming persisted keys the web reads, or deciding whether two PRs ship separately (backfills, projections, schema). Multi-PR migration with deploy-safe gates; needs `Release branch`, `Data store`, `Identity stores`.
---

# Stored-shape migration

Drive the migration for `$ARGUMENTS` (the row or DAO being reshaped). Roles and tools come from the repo's vocabulary (the `repo-vocabulary` dependency): `<base>`, `<release>` (the branch production ships from), the `Data store` and the `Identity stores`. An undefined key follows the `repo-vocabulary` dependency.

## Confirmation gates

This migration changes data in shared stores, so each step asks first. Before every step below (opening each PR in step 1, the heal in step 2, and each backfill or data-store write run), state the step, what it changes, the deploy-safe gate it depends on (the previous PR is live, the heal result is clean) and whether that gate is met, then ask once via ask-user. A no, or a gate that is not met, stops the run. Read-only work (the spec, the row classification in step 3) needs no ask. A yes covers that one step only.

## 0. Spec (local, never committed)

see `references/stored-shape-execution.md`.

## 1. One plan and one PR per step

see `references/stored-shape-execution.md`.

## 2. Heal (after PR 1 is live)

see `references/stored-shape-execution.md`.

## 3. Classify the rows that are left (read-only)

see `references/stored-shape-execution.md`.

## 4. Close out

see `references/stored-shape-execution.md`.

## Also covers

- **Release sequencing:** When deciding whether two PRs must ship separately or can share an umbrella: read `references/release-sequencing.md`.