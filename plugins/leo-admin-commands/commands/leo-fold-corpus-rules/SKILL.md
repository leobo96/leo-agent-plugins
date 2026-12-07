---
name: leo-fold-corpus-rules
description: Use when folding a corpus of rules into their owning skill's references/ — alias for the `leo-dev-ex-fold-corpus-rules` skill; see that skill for full rules, steps and output.
model: inherit
tools: Read, Grep, Glob, Write, Patch, Bash, Agent, AskUserQuestion, Skill, TodoWrite, ToolSearch, Artifact, ArtifactData, ArtifactComments
disable-model-invocation: true
---

# Fold corpus rules into skill references (alias)

This command is an alias for the `leo-dev-ex-fold-corpus-rules` skill. All rules, guard rails, steps and output are defined there:

- `plugins/leo-dev-ex/skills/leo-dev-ex-fold-corpus-rules/SKILL.md` — policy, guard rails, steps, output
- `plugins/leo-dev-ex/skills/leo-dev-ex-fold-corpus-rules/references/` — execution mechanics

Invoke the `leo-dev-ex-fold-corpus-rules` skill directly rather than this alias when possible.
