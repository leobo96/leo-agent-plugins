# Declutter execution

Command mechanics behind the `leo-declutter` policy. `SKILL.md` carries the hygiene rules and consent boundaries; this file carries the exact shell invocations.

## Prune landed branches and worktrees

see `references/prune-landed-branches.md`.

## Scout in parallel (read-only)

**Dead code:** the repo's Dead-code command (Orchestrator key; e.g. `pnpm knip` + `pnpm sherif`); grep each hit in every source root, handler/entry-point strings and workflows. Bucket SAFE / SUSPECT.

**Comments:**
```bash
node <skill dir>/scripts/scan-comments.mjs <repo> <scratchpad>/comments.txt
```
then hand-sort hits against the Comments rules of `leo-typescript-core` (history, plan pointers, dividers, commented-out code, orphan `.docs` paths).

**Setup + memory:** always-loaded token budget, broken symlinks, dead hooks, memory duplicates / redundant-with-rules / shipped / contradicted (verify each with one command).

## Edit in batches — one commit each, the repo's Typecheck command (forced past the cache, scope per `Typecheck policy`) green before each

Work in a fresh worktree off `origin/<Base branch>` (the Integration branch only when the developer asks for the integration path), install dependencies first. Run the dead-code tool there, never in the primary checkout.

1. **Files + deps.** Lockfile diff must be deletions only. Keep anything tied to an open ticket (`@deprecated … <ticket id>`, a pending backfill) or a branch in flight.
2. **Un-export.** Run the Dead-code command's autofix for exports and types (e.g. `pnpm knip --fix --fix-type exports,types`), then `git checkout --` every `index.ts` barrel, file declaring a TS `namespace` (e.g. a vendor `*.types.ts`) and `*.events.ts`. A barrel type error → restore that one `export`. Then `biome lint --only=correctness/noUnusedVariables --max-diagnostics=500` on the touched files and delete the locals that just died.
3. **Commented-out code** (agent).
4. **History comments** (agent): rewrite to current behavior, keep a one-line constraint-reason, comments only. Verify every agent batch:
   ```bash
   git diff | grep '^[-+]' | grep -v '^[-+]\s*\\(//\\|\\*\\|/\\*\\|{/\\*\\)'
   ```
   shows no code. A hit that is a code line with a trailing comment passes only if the code part is identical.

Open one draft PR with deliberately-skipped items listed; land via the user-invoked `leo-ship` (read its `SKILL.md`, it cannot be loaded as a skill).

## Setup + memory — propose, then apply on approval

- **First:** `cp -R <memory dir> <scratchpad>`. Edits there are unrecoverable otherwise.
- Regex only the exact target (`[[slug]]` whose `slug.md` doesn't exist → `` `slug` ``). No "tidy leftovers" passes. After: `diff -r <backup> <dir>` — every changed line must be a link change; anything else → restore that file from the backup.
- Disabled skills: move dirs to `~/.claude/skills-archive/`; **keep** their `skillOverrides` entries — removing them re-enables the skills.
- Plans older than 30 days → `archive/` inside the `Plans folder`.
- Repo config (rules, hooks) ships as its own small PR.

## Traps

see `references/traps.md`.

## Report

TL;DR table, one row per picked area (before → after; branches/setup rows show counts, not PRs), then: PR links, what was deliberately left, open questions, one `Next:`.

## Traps reference

see `references/traps.md`.
