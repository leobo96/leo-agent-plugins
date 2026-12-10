> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Registry-only dependencies: design

Status: draft for approval. Size: project (tier L), several PRs.

## Intent and why
Plugins should be independent. Today a plugin's own `*-dependencies` skill names the plugin and skill behind each alias, and plugin text still names other plugins in about 44 places across 8 plugins (scan of `main`, 2026-12-09). The goal: every plugin depends on the composition registry and on nothing else, so a plugin can be edited or replaced without touching any other plugin.

Dependency (what a plugin needs) is a separate question from control (who directs or invokes whom). This change touches dependency only. Control stays as in `ARCHITECTURE.md`.

## Goals
- One machine-readable table in `leo-composition-root` maps every alias to a plugin and a skill or agent.
- Each plugin's dependencies skill has one required row, `registry`, and no other module.
- Outside the registry, plugin text names no other plugin, skill or agent; it uses alias words.
- The repo vocabulary (the concept keys such as `Base branch`) moves into `leo-composition-root`, so the one required alias, `repo-vocabulary`, resolves inside the registry plugin itself.
- A test enforces both rules.

## Non-goals
- Changing who directs whom, any skill's behavior, or any agent's tools.
- A runtime or install-time dependency mechanism. Manifests have no dependency field today and this change adds none.

## Anti-goals
- A registry that grows rules of its own. It stays a lookup.
- Two places that define the same alias.

## Constraints (found in the repo)
- 45 alias rows today, 27 distinct aliases, and no alias resolves to two different targets, so one global alias namespace works.
- Constitution and soft-skills are reached through aliases (`agent-conduct`, `workflow-fallbacks`, `handoff`, `role-playing`, `team-messaging`, `local-servers`); they stay required or optional as today. `repo-vocabulary` moves with the vocabulary into the registry plugin.
- The vocabulary skill `leo-constitution-repo-concepts` (SKILL.md, `references/concepts.md`, `references/harness-mapping.md`, evals) is referenced by name in `scripts/setup/leo-setup.py`, `scripts/setup/leo-prereqs.py`, tests 24, 26 and 32, `tests/allowlist-claude-terms.txt`, `scripts/evals/cases.tsv`, the constitution's behavior-rules skill and docs. Plugins use only the alias.
- `leo-admin` commands must name a concrete skill because a slash command needs a fixed target. They stay an explicit exception, listed in the registry.
- Draft PR #160 merges `leo-admin-commands` and `leo-personal` into `leo-admin`. This work starts after it lands.
- Test 33 and the star-layout tests assert the current shape and are rewritten, not deleted.

## Approaches
- **A. Central registry table (chosen).** One table in `leo-composition-root`, one `registry` row per plugin, a test that bans plugin names outside the registry. One place to maintain; one large edit; the registry becomes required everywhere.
- **B. Per-plugin tables pointing at registry roles.** Smaller edit, about 45 rows stay duplicated, and nothing says what a role resolves to without also listing it centrally.
- **C. Roles in words, the tech lead's brief supplies skills.** Workers fully standalone, but cannot deliver rules that must apply with no brief, such as the repo vocabulary.

Chosen: A, because it is the only one with a single place to maintain and a test that can enforce the rule.

## Design
0. **Vocabulary moves.** `git mv` the skill to `leo-composition-root` as `leo-composition-root-repo-concepts` (my call: skills carry their plugin's prefix). Its content is unchanged. The `repo-vocabulary` registry row targets it, required. The constitution loses the skill and keeps agent behavior rules, engineer roles and the stand-ins; it gets the same single `registry` row as every plugin.
1. **Registry table.** `plugins/leo-composition-root/skills/leo-composition-root/references/registry.md`, columns `Alias | Kind | Target plugin | Target name | Need`. It holds the 27 aliases above plus a section for the `leo-admin` command exception. `modules.md` stays as the prose map.
2. **Plugin dependencies skill.** Each of the 13 plugins keeps `<plugin>-dependencies` with one row: `registry | leo-composition-root | skill leo-composition-root | required`. The skill says: to resolve "the `<alias>` dependency", look it up in the registry. Need (optional or required) is read from the registry row.
3. **Plugin text.** Replace direct plugin, skill and agent names with alias words ("the `coder` dependency"). Exact names stay only where the harness needs them (an agent's `skills:` preload, hooks, templates) and in the registry.
4. **Composition root rules.** Update its `SKILL.md`: resolution goes through `registry.md`; it still holds no rule about any module.
5. **Tests.** Rewrite test 33: every plugin except the registry depends only on `leo-composition-root`; the registry depends on nothing; every alias used in text exists in `registry.md`; every registry target exists; no plugin outside the registry names another plugin or skill (allowlist: harness-required names and `leo-admin` commands).

## Behavior change
- Installing any plugin without `leo-composition-root` now fails the "required" rule for the whole alias mechanism. Optional aliases still degrade by skipping the step.
- Required aliases now resolve through the registry, one hop further.

## PR split
1. Land #160 first.
2. Registry table and composition-root changes, with the new test in report-only mode.
3. Per-plugin migration, one PR per plugin or small batch: dependencies skill plus text, in the order soft-skills, constitution, roles, ctpo, dev-ex, admin.
4. Turn the test on as a hard failure and remove the old star-layout assertions.

## Calls I made
- Skill renamed to `leo-composition-root-repo-concepts` rather than keeping its old name in a new plugin. Repos that name the old skill in their own CLAUDE.md need the new name; the setup scripts are updated, external repos are not.

## Left to the builder
- Exact allowlist for harness-required names.
- Whether `registry.md` is a markdown table or JSON (the test reads it either way).
- Wording of alias words where text currently names a skill with no alias yet; a new alias is added to the registry first.

## Risks
- A missed direct name breaks nothing at run time but fails the new test; the PR order above keeps it report-only until the end.
- The constitution naming three plugins today must be cleaned in step 3 before the hard test.

## Revision: capability and knowledge aliases (hybrid)
Chosen after PR #161 was drafted. The registry mixed two kinds of alias, so each row now has a Type.
- **Capability** (another plugin does the work: agents, gates, ship, hotfix, triage, issue creation): the registry row names only the owning plugin. The owning plugin's dependencies skill has a `## Provides` table, `| Capability | Kind | Name |`, that maps the capability to its own skill or agent. A plugin renames its own skills without touching the registry or any caller.
- **Knowledge** (rules the caller loads into its own context: `repo-vocabulary`, `agent-conduct`, `workflow-fallbacks`, `engineer-roles`, `secure-coding`, `spec-driven-coding`, `typed-language-rules`, `serverless-hosting`, `authentication`, `interface-copy`, `test-strategy`, `owner-preferences`, `bug-diagnosis`, `role-playing`, `handoff`, `team-messaging`, `local-servers`): the registry row names the plugin and the exact skill, as before.
- Resolution of a capability: registry gives the plugin; that plugin's Provides table gives the skill or agent; load or dispatch it.
- Registry columns: `Alias | Type | Plugin | Name | Need`; capability rows have `-` as Name.
- Tests: every capability row has a matching Provides row in the owning plugin and its target exists; every knowledge target exists.
- Call I made: the split above (34 capabilities, 18 knowledge, plus `registry` itself as knowledge). Moving an alias between types is one row plus one Provides row.
