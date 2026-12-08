---
name: leo-dev-ex-add-skill-to-organization
description: Use when a new or unplaced skill (or a set of skills) must be assigned to the plugin and role agent that should own it; analyzes the skill against the organization and asks the user when the owner is not clear.
argument-hint: <skill path | skill name | folder of skills>
disable-model-invocation: true
---

# Add skill to organization

Place these skills: $ARGUMENTS

A skill belongs to exactly one plugin (its home) and is preloaded or called by zero or more role agents. This skill decides both, asks when the evidence is split, and edits only after the user confirms.

## Guard rails

- **One home per skill.** Never copy a skill into two plugins; a second consumer references the skill by name.
- **Generic first.** A skill with product names or mechanics in `SKILL.md` is generalized (vocabulary technique, policy/exec refactor) before it is placed, or flagged repo-specific and left out of the plugins.
- **Ask, never guess.** Every unresolved owner goes through AskUserQuestion, one question per skill, recommended option first. A set of skills never shares one answer by default.
- **Third-party skills are vendored, never left as-is.** An upstream skill (foreign author, license, or a `name` that differs from its folder) is either folded into an existing skill as a `references/` doc, or becomes a new skill under the `leo-<plugin>-<role>-<topic>` naming convention. Keep upstream author and license in the vendored file; the user chooses fold or new skill when both fit.
- **A user-invoked source is mined, not copied.** When the upstream skill or plugin is user-invoked (`disable-model-invocation`, slash-command workflow, output style), extract only the knowledge a model can use on its own and vendor that as `references/` or a model-invocable skill; drop the command, its interview or tooling steps and any detector scripts.
- **No new user-invoked-only skills from vendoring.** A vendored skill is model-invocable (no `disable-model-invocation`) and attaches to an agent; a vendored workflow with no agent consumer folds into an existing skill's `references/`. Strip `disable-model-invocation` and any alias command unless the user asks for one.
- **Split by lane.** A skill that mixes design and engineering content is split: design parts go to `leo-product-design-*` (or fold into one), engineering parts to `leo-product-eng-*`.
- **No edits before the plan is confirmed.** The analysis is read-only; moves, frontmatter and agent edits come after.
- **Never commit or push.** Report the files changed.

## Steps

1. **Load the input.** Read every `SKILL.md` named by the argument (a folder means every skill under it) with its `references/` and `scripts/` listing. No argument: list skills that sit outside `plugins/*/skills/` or are referenced by no agent, and ask which to place.
2. **Load the organization.** Follow `references/organization-map.md`: plugins, their role, agents and the skills each agent preloads.
2b. **Check each skill is generic** before scoring, per `references/generic-check.md`: the vocabulary technique (product names become concept keys) and the policy/exec refactor (mechanics move out of `SKILL.md`). Classify generic, fixable or repo-specific; a repo-specific skill is not placed in a plugin.
3. **Score each skill** against the criteria in `references/placement-criteria.md`: lane (product, platform, QA, prodops, dev-ex, librarian, soft-skills), audience (agent-only or user-invoked), and the agent that would use it.
4. **Classify the result** per skill:
   - **Clear:** one plugin leads on at least two criteria and none contradicts it.
   - **Conflict:** two plugins tie, criteria point at different lanes, or the skill spans lanes (for example a skill that both ships code and triages errors).
   - **Misfit:** no plugin fits; the choice is a new plugin or a split of the skill.
5. **Resolve conflicts.** For each conflict or misfit, AskUserQuestion with 2-4 options (candidate plugins, split the skill, new plugin), the evidence in the question in one or two sentences, recommended first.
6. **Show the plan** as a table: skill, generic status (generic, fixed, repo-specific), home plugin, consuming agents, alias command (yes/no), why. Then AskUserQuestion to confirm before any edit.
7. **Apply** the confirmed plan per `references/apply-placement.md`.
8. **Report** the table, the files changed, the checks run, and what is unverified.


Writing or slimming the skill itself: read `references/lean-skill-writing.md`.

Proving a skill change helps: `references/eval-preregistration.md`.
