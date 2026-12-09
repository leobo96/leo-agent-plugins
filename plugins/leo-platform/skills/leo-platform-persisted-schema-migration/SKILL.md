---
name: leo-platform-persisted-schema-migration
description: Use when changing a persisted row's stored shape or renaming persisted keys the web reads, or deciding whether two PRs ship separately (backfills, projections, schema). Multi-PR migration with deploy-safe gates; needs `Release branch`, `Data store`, `Identity stores`.
---

# Stored-shape migration

Drive the migration for `$ARGUMENTS` (the row or DAO being reshaped). Roles and tools come from the repo's vocabulary (the `leo-constitution` module (repo-concepts)): `<base>`, `<release>` (the branch production ships from), the `Data store` and the `Identity stores`. An undefined key follows the `leo-constitution` module (repo-concepts).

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