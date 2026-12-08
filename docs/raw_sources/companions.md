# Companions and prerequisites

## Superpowers: recommended companion, with fallback
`leo-core-plugin` works with the `superpowers` plugin but does not require it. Install it for the full workflow: `claude plugin install superpowers@claude-plugins-official`.

- **Why not a manifest dependency:** `plugin.json` `dependencies` are always hard. A hard dependency would disable `leo-core-plugin` whenever `superpowers` is off, and the fallback would never run.
- **With superpowers:** its skills (brainstorming, writing-plans, TDD, debugging, review, ...) are used, under the user's rules (5-bullet plan and "go" gate, no per-task typecheck, coders never create worktrees, consent only for shared branches).
- **Without it:** `leo-constitution-superpowers-stand-ins` maps each superpowers skill to a stand-in: `leo-product-eng-coder-spec-driven`, `leo-qa-debug-bug-fix-verification`, `leo-constitution-agent-behavior-rules`, `leo-platform-git-flow-release`, or a compact section in the fallback skill itself (brainstorm, plan, subagent and inline execution, request and receive review, finish a branch, write a skill).
- **Adding a leo skill that overlaps a superpowers one:** add a row to the coverage map in `skills/leo-constitution-superpowers-stand-ins/SKILL.md`.


## Prerequisites
`plugins/leo-guardians/prereqs/manifest.json` lists each util with a content-grep detector. At SessionStart the plugin reports what the repo lacks; when an edit relies on a missing one a PostToolUse gate tells Claude to create it first (once per session per id). The `scripts/setup/leo-setup.py` tool installs from `plugins/leo-guardians/prereqs/templates/<id>/` after one confirmation. `plugins/leo-guardians/prereqs/INVENTORY.md` documents where to place each, how to implement it, a usage example, and how to verify it.

Per-repo overrides: `.claude/prereqs.json` → `{ "<id>": { "path": "...", "ignore": true } }`.
