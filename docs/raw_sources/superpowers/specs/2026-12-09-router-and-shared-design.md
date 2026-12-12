> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Router as composition layer, and one shared plugin

## Intent
Registry (alias table) and the repo vocabulary are the same kind of thing: the shared language every plugin resolves. The router (was ctpo) is the one plugin that directs work, so it should also be the composition layer. The constitution and soft-skills are both rules and conventions that apply to everyone, so they should be one plugin. Fewer plugins, one obvious root.

## Goals
- `leo-router` = composition layer + orchestrator: registry, repo vocabulary, modules map, and the routing (formerly `leo-ctpo`).
- `leo-shared` = `leo-constitution` + `leo-soft-skills` in one plugin.
- 13 plugins become 11: router, shared, admin, guardians, dev-ex, librarian, platform, prod-ops, product, qa, security.
- Dependency model unchanged: every plugin except the router has one required `registry` row pointing at the router; the router depends on nothing.

## Non-goals
- No change to capability/knowledge typing, to control (who directs whom) or to the guardians hooks' behaviour.
- No change to what any skill says beyond names and the merged dependencies skills.

## Anti-goals
- Weakening skill firing by merging skills with different triggers; skills keep their own descriptions.

## Constraints
- Skill text uses alias words, never plugin names; the name scanner exempts only the router's registry skill (not the whole router plugin).
- Dependencies skills do not name `references/...` (case 23); each SKILL.md under 9.5 KB (the qa test-architecture skill already fails this on main; not part of this change).
- History files (dated audits, `leo-renames.tsv`, `move_skills.sh`, older changelog entries) keep old names.

## Approaches
1. **Umbrella PR, three commits (chosen by the user).** Rename ctpo to router (done, `dbfeb998`); merge composition-root into router; merge constitution and soft-skills into `leo-shared`. One draft PR, reviewable per commit.
2. Three stacked PRs: same steps, separately reviewable; rejected by the user for the extra merge overhead.
3. Fold constitution into the router too: rejected earlier (workers would load the orchestrator to read rules).

## Design
**Router merge.** Move `leo-composition-root` skills into `leo-router` as `leo-router-registry` (was `leo-composition-root`: map, `references/registry.md`, `references/modules.md`) and `leo-router-repo-concepts` (the vocabulary, with its evals and setup scripts). My call: they stay two skills with their own descriptions (the registry resolves aliases; the vocabulary answers "what is the base branch"), co-located in one plugin, instead of one merged skill, so each keeps its firing trigger. `leo-composition-root-dependencies` is deleted; `leo-router-dependencies` becomes the registry's own dependencies skill with no `registry` row (the router depends on nothing). Registry rows `registry` and `repo-vocabulary` point at `leo-router`; every other plugin's one row reads `| registry | leo-router | skill leo-router-registry | required |`.
**Shared merge.** One `leo-shared` plugin holds all skills of both, renamed `leo-shared-*` (agent-behavior-rules, engineer-roles, superpowers-stand-ins, create-slides-artifact, dev-servers, feature-map, handoff, impersonate-role, whats-next, write-team-messages) and one `leo-shared-dependencies` skill with the single `registry` row. Registry rows for their aliases repoint to `leo-shared`. Install-path mentions of `leo-constitution` (the leo-add-rule allowlist entry, setup scripts, guardians hook paths) are updated.
**Tests.** Case 33 and 34: the registry plugin is `leo-router`; the router depends on nothing; every other plugin has the one row; scanner exemption narrows to `leo-router/skills/leo-router-registry/` plus `leo-router/agents` alias words are fine (they use alias words, not names). Count checks (13 plugins) become 11. Manifests (`plugin.json`, `.claude-plugin/plugin.json`, `marketplace.json`) updated; new `leo-shared` starts at the higher of the two old versions plus a bump.
**Docs.** README, CONTRIBUTING, ARCHITECTURE, FEATURE_MAP, wiki org-model, CHANGELOG (migration note: reinstall `leo-router` and `leo-shared`; the plugins `leo-ctpo`, `leo-composition-root`, `leo-constitution`, `leo-soft-skills` are gone), the chart artifact.

## Left to the builder
Exact skill order of moves, test assertion wording, and where a cross-reference needs a new alias.
