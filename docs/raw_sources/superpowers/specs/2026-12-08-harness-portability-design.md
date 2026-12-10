> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Harness portability: neutral core, adapters later

Status: draft, awaiting approval. Size: project (umbrella PR, one sub-PR per layer).

## Intent and why

The plugins assume Claude Code. The owner wants a hedge against vendor lock-in, with no second harness chosen yet. The goal is that moving to or adding another harness costs a mapping file and a hook wiring, not a rewrite.

## Goals

- Repo vocabulary readable from `AGENTS.md`, with the existing locations still honoured.
- Skill and agent text states what to do in capability words, with one mapping table per harness.
- Guard logic lives in harness-neutral shell scripts; the Claude `hooks.json` is one thin wiring of them.
- No hard dependency on the `superpowers:` plugin.
- Claude Code behaviour is unchanged after every sub-PR.

## Non-goals

- No adapter, hook wiring or install manifest for any second harness. Only the seam and a documented gap.
- No change to what any skill decides or recommends.
- No rewrite of `SKILL.md` content beyond naming Claude tools, models and paths.

## Anti-goals

- A neutral layer that no harness uses and that rots.
- Breaking the hooks, `scripts/setup` or `tests/run.sh` for Claude Code users.
- Speculative abstractions: each seam is justified by an audited coupling.

## Constraints

- `leo-lib.sh` (`leo_repo_value`, `leo_repo_token`, `leo_repo_list`) is read by every guard; its contract must not change.
- `.claude/repo-values.json` and `CLAUDE.md` stay valid sources, so existing repos keep working.
- `CLAUDE.md` in this repo is now a symlink to `AGENTS.md` (this session).
- `tests/run.sh` fails on a cited vocabulary key with no concept row; keep that gate green.

## Approaches considered

- **A. Neutral core, adapters later (chosen).** All six audited couplings are addressed in a neutral form; only the Claude mapping and hook wiring are filled in. Trade-off: nothing runs on a second harness yet.
- **B. Data layer only.** Vocabulary, `superpowers:` dependency and packaging. Smallest, but leaves tool and model wording and hooks tied to Claude.
- **C. Two harnesses now.** Full adapters. Proves portability but is speculative and the largest build.

Chosen by the owner in conversation: A.

## Audit baseline (files matching, plugins/scripts/tests)

| Rank | Coupling | Spread |
|---|---|---|
| 1 | `CLAUDE.md` and `.claude/` paths | `scripts/setup`, `leo-guardians`, `leo-dev-ex`, `leo-product`, `leo-soft-skills` and others; no file mentions `AGENTS.md` |
| 2 | Hooks via `hooks.json` and `${CLAUDE_PLUGIN_ROOT}` | `leo-guardians`, `scripts/setup`, `leo-dev-ex` |
| 3 | Claude tool names (`AskUserQuestion`, `Agent`, `mcp__*`) | 12 plugins |
| 4 | Claude model tiers (haiku, sonnet, opus) | `leo-soft-skills`, `leo-qa`, `leo-constitution` and others |
| 5 | `superpowers:` references | 5 plugins |
| 6 | `.claude-plugin/marketplace.json`, `enabledPlugins` | repo root |

Counts are file matches only; individual hits may be incidental (comments, changelog, tests).

## Decided design (sub-PRs, in order)

1. **Vocabulary lookup.** Resolution order becomes `AGENTS.md` `## Orchestrator`, then `CLAUDE.md`, then `.claude/repo-values.json`. `leo-lib.sh`, `scripts/setup` and the skills and docs that cite the paths are updated together. `setup` writes new keys to the same place it does today unless told otherwise.
2. **Capability wording.** Skill and agent text replaces `AskUserQuestion`, `Agent` and model names with capability words ("ask the user", "delegate", "cheap, standard or strong model"). One mapping doc, `docs/raw_sources/harness-mapping.md`, carries a Claude Code column filled in and other columns marked unmapped.
3. **Hook seam.** Guard logic stays in `plugins/leo-guardians/hooks/guards/*.sh`. Claude wiring stays in `hooks.json`. A doc lists each guard's event, matcher, input and decision contract so another harness can wire it. Guards that read Claude-specific hook JSON get the parsing isolated in one helper.
4. **superpowers dependency.** Remove `superpowers:` references that are hard requirements; keep `leo-constitution-superpowers-stand-ins` as the fallback.
5. **Packaging note.** Document that `marketplace.json` is the Claude install path and that skills are plain `SKILL.md` for manual use elsewhere. No second manifest.

## Left to the builder

- Exact helper shape for hook-input parsing in step 3.
- Whether `setup` should offer a harness-neutral write target or only read it (step 1).
- Wording of the capability phrases and the mapping table layout (step 2).
- How to batch sub-PRs and in what order if one step turns out larger than expected.

## Open risks

- Not tested on any other harness; the seams are untested outside Claude Code.
- The audit counts files, not hits; step 2 may be larger than it looks.
- `tests/run.sh` and evals reference Claude paths and tool names and will need updating alongside.
