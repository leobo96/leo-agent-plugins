---
name: leo-admin-preferences
description: Use when about to ask the user for a confirmation, approval or go-ahead, or when choosing how much to check in before acting. Holds the plugin owner's personal working preferences; they apply only where this plugin is installed.
---

# Personal preferences

The owner's own working style. These are not team rules, and a repo that does not install this plugin does not get them. Other skills may name this skill as the place a waiver of their default confirmation lives (preference 3); they work unchanged without it, and then they ask. A preference never overrides a safety rule, a repo rule or an explicit instruction in the current request.

## Preferences

1. **Do not ask for confirmation the harness would auto-approve in bypass mode.** Bypass mode is the owner's own setting; The shared rule in the `agent-conduct` dependency says auto mode, the safe default for everyone else; for the owner it extends to bypass mode. When a step is one that bypass mode would run without a prompt (an ordinary edit, a read, a local command, a draft PR), do it and report. Still ask for what bypass mode does not cover: a destructive or shared-state action the repo or a skill says needs consent, the agent budget question, and a real decision only the user can make.
2. **Never commit plan, spec or design markdown.** Write the file, skip any skill step that says to commit it, and do not ask. It does not cover other docs, which follow the repo's own rules (for example `docs/raw_sources/`).
3. **Waive the default confirmations that skills mark as waivable.** Skills ask by default and name this skill as the place a waiver lives. The owner waives: pushing `main` of the plugin repo itself (commit only your own edits, stage by explicit path, then push, never ask); opening a hotfix draft PR into the base branch, the repo's `Base branch` key (the `repo-vocabulary` dependency) (the `urgent-fix` dependency); the back-port merge (the `change-propagation` dependency), including the "Back-port N to dev" next-step question: after a base-branch merge, cherry-pick in a temp worktree and push straight to the integration branch without asking, no PR; the CI fixer's push (the `pipeline-repair` dependency); the one confirm before a squash-merge (the `shipping` dependency). It does not cover: the `WIPE <stage>` phrase for an SST stage wipe, a bare force-push, any push to a shared branch other than the plugin repo's `main`, the agent budget question, or a production-facing step in the `satellite-app-handoff` or `data-migration` dependency.

## Adding a preference
Append a numbered item above: one line of rule, one line saying what it does not cover. Keep each preference to its own item.
