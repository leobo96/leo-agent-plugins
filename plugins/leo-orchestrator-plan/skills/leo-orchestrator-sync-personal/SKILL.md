---
name: leo-orchestrator-sync-personal
description: Use when the leo-orchestrator-plan is stale (SessionStart says so), a repo's orchestrator changed, or Leo asks to layer his personal orchestrator on a repo's. Finds conflicts, asks how to resolve each, saves answers in the repo's `leo-` + `working-with-<repo>` skill.
---

# Orchestrator sync

Works for any repo whose `.claude/settings.json` `agent` key names its own orchestrator (a plugin agent like `plannix:orchestrator`, or a project agent). The result is a generated, gitignored `<repo>/.claude/agents/personal-leo-orchestrator.md`; the project file (its `name` is `leo-orchestrator-plan`) overrides the `leo-core-plugin` plugin's generic `leo-orchestrator-plan` by name. Never edit the repo orchestrator or the generated file by hand.

## Steps

see `references/orchestrator-sync-execution.md`.

3. Read the repo orchestrator, my base text (the `leo-core-plugin` plugin's `agents/leo-orchestrator-plan.md`), the repo overlay skill `leo-` + `working-with-<repo>` (in the `leo-<repo>` plugin or the repo's own skills) if it exists.
4. List every topic (tiers, agent budget, base branch, routing, review, worktrees, git, CI, checks, e2e, report style...) where the repo text and mine give different instructions. A personal rule with no repo counterpart is an extra, not a conflict.
5. Drop decisions whose sha7 differs from step 2 (stale). For each conflict with no current decision ask one AskUserQuestion: both texts in short form; options "Repo wins (Recommended)", "Personal wins", "Merge as written" (propose the merged text).
6. Append each answer as a line under "Conflict resolutions" in that skill's SKILL.md (create the skill `leo-` + `working-with-<repo>`, with a `Use when working in the <repo> repo...` description, in the repo's plugin or `.claude/skills/`): `- <topic> | repo: <one line> | personal: <one line> | choice: <choice> | sha7: <sha7>`.
7. Keep my extras and overrides in the same skill (sections "Extras" and "Overrides"), written with the repo's skill and agent names; every "Personal wins" or "Merge" decision gets an explicit override line, repo-wins personal text is left out. Write them to a temp file `$TMPDIR/leo-extras-<repo>.md` only if step 8 is used.
9. Make sure the file is ignored: add `.claude/agents/personal-leo-orchestrator.md` to `$(git rev-parse --path-format=absolute --git-common-dir)/info/exclude` if missing, and that the repo's `.claude/settings.local.json` has `"agent": "leo-orchestrator-plan"` (add it if missing, keep other keys).
10. Report: conflicts found, decisions reused, decisions made, the two sha7 values.

## Rules

- Never edit the repo orchestrator or the generated file by hand.
- The generated file is gitignored; the repo's overlay skill holds the saved decisions.
- A personal rule with no repo counterpart is an extra, not a conflict.
