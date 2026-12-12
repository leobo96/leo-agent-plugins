> **Superseded (historical):** written before the 13-plugin layout (`leo-registry`, `leo-shared`, `leo-ctpo` and others). Plugin names below may be old; see ARCHITECTURE.md and `plugins/leo-registry/skills/leo-registry/references/modules.md` for the current state.

# Registry-only dependencies Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Every plugin depends only on `leo-composition-root`, which holds one machine-readable alias table and the repo vocabulary.

**Architecture:** `references/registry.md` in `leo-composition-root` maps 27 aliases to a plugin and a skill or agent. Each plugin's dependencies skill shrinks to one required `registry` row. Plugin text keeps alias words only. A new test, case 34, enforces the table and the no-names rule; it starts report-only and becomes a hard failure in the last task.

**Tech Stack:** Markdown skills, bash test cases in `tests/cases/`, Python 3 setup scripts.

**Spec:** `docs/raw_sources/superpowers/specs/2026-12-09-registry-only-dependencies-design.md`

**Fast check for one case** (the full suite is `bash tests/run.sh`, about 2 minutes):
`SRC_DIR="$PWD/tests"; source "$SRC_DIR/lib.sh"; source tests/cases/34-registry.sh; echo "passed: $PASS failed: $FAIL"`

## Global Constraints
- Start only after draft PR #160 (`leo-admin`) is merged; rebase first.
- Registry table columns, in this order: `Alias | Kind | Target plugin | Target name | Need`. `Kind` is `skill` or `agent`; `Need` is `required` or `optional`.
- Dependencies skill row for every plugin except the registry: `| \`registry\` | \`leo-composition-root\` | skill \`leo-composition-root\` | required |`. The registry's own table says "None: this plugin depends on no other module."
- The alias `repo-vocabulary` targets skill `leo-composition-root-repo-concepts`, required.
- Skills keep their content; only names, paths and references change. No change to who directs whom.
- Manifests get no dependency field. Each plugin version bumps by a patch.
- Stage explicit paths only; one commit per task; draft PRs.

## Review Focus
- An alias used in plugin text but missing from the registry. Expected: test 34 fails and names the alias.
- A registry target that does not exist (typo, renamed skill). Expected: test 34 fails and names the row.
- The moved vocabulary skill still referenced by its old name anywhere (setup scripts, tests 24, 26, 32, allowlist, evals, docs). Expected: a grep for `leo-constitution-repo-concepts` returns nothing outside `CHANGELOG.md`.
- `leo-setup.py` or `leo-prereqs.py` failing to find `concepts.md` after the move. Expected: `python3 scripts/setup/leo-setup.py --help` and their tests in `scripts/setup/tests` pass.
- A plugin naming another plugin again after the hard flip. Expected: test 34 fails with the file and the name.

---

### Task 1: Registry table and its test (report-only)

**Files:**
- Create: `plugins/leo-composition-root/skills/leo-composition-root/references/registry.md`
- Create: `tests/cases/34-registry.sh`
- Modify: `plugins/leo-composition-root/skills/leo-composition-root/SKILL.md` (resolution steps point to `registry.md`)

**Interfaces:**
- Produces: `registry.md` rows `| \`alias\` | skill|agent | \`leo-plugin\` | \`name\` | required|optional |` for the 27 aliases found in the 13 current dependencies skills, plus a `## Exact-name exceptions` section listing the `leo-admin` commands.
- Produces: test helper `registry_rows` in case 34 that prints `alias<TAB>plugin<TAB>name<TAB>need`.

- [ ] **Step 1: Write the failing test** in `tests/cases/34-registry.sh`, checks named: `"registry lists every alias used by a dependencies skill"`, `"every registry target exists"`, `"no alias resolves to two targets"`, `"registry rows match the current per-plugin tables"`. Each prints the offending alias or row on failure; expected value is the empty string.
- [ ] **Step 2: Run the fast check.** Expected: FAIL, `registry.md` not found.
- [ ] **Step 3: Create `registry.md`** by extracting the rows from the 13 `*-dependencies` skills (one row per distinct alias; the 45 rows collapse to 27 since no alias has two targets). Add the exceptions section.
- [ ] **Step 4: Edit `SKILL.md`**: "How to resolve a dependency" now says open `references/registry.md`, find the alias, load or dispatch the target, apply the Need fallback. Keep the "holds no rule about any module" sentence.
- [ ] **Step 5: Run the fast check.** Expected: PASS, 0 failed.
- [ ] **Step 6: Commit** `git add` the three paths; message `registry: alias table for every plugin`.

### Task 2: Move the vocabulary into the registry plugin

**Files:**
- Move: `plugins/leo-constitution/skills/leo-constitution-repo-concepts/` → `plugins/leo-composition-root/skills/leo-composition-root-repo-concepts/` (SKILL.md, `eval/`, `references/concepts.md`, `references/harness-mapping.md`)
- Move: `plugins/leo-constitution/evals/leo-constitution-repo-concepts/` → `plugins/leo-composition-root/evals/leo-composition-root-repo-concepts/`
- Modify: skill frontmatter `name`; `scripts/setup/leo-setup.py:247,266`; `scripts/setup/leo-prereqs.py:149`; `tests/cases/24-generic-skills-name-concepts-not-product.sh:8`; `tests/cases/26-vocabulary.sh`; `tests/cases/32-optional-vocabulary.sh`; `tests/allowlist-claude-terms.txt`; `scripts/evals/cases.tsv:3`; `plugins/leo-constitution/skills/leo-constitution-agent-behavior-rules/` (its mention); `plugins/leo-dev-ex/skills/leo-dev-ex-add-skills-to-organization/references/` (its mention); `registry.md` row `repo-vocabulary`; `docs/` mentions outside `raw_sources` history.
- Test: `tests/cases/26-vocabulary.sh` (existing) plus a new check in case 34.

**Interfaces:**
- Consumes: Task 1 `registry.md` row for `repo-vocabulary`.
- Produces: skill `leo-composition-root-repo-concepts`; the old name appears nowhere outside `CHANGELOG.md`.

- [ ] **Step 1: Add the failing check** to case 34: `"vocabulary skill lives in the registry plugin"` expects `sk leo-composition-root-repo-concepts` to resolve and `git grep -l leo-constitution-repo-concepts` (excluding `CHANGELOG.md`, `docs/raw_sources/` dated history) to print nothing.
- [ ] **Step 2: Run the fast check.** Expected: FAIL.
- [ ] **Step 3: `git mv` the skill and eval folders**; rename the eval script file and update the `name:` line.
- [ ] **Step 4: Update every reference** in the Modify list with a path-aware replace (`leo-constitution-repo-concepts` → `leo-composition-root-repo-concepts`); in `leo-setup.py` and `leo-prereqs.py` the path is built from `skills/<name>/references/concepts.md`, so only the name changes. Point the `repo-vocabulary` registry row at the new skill.
- [ ] **Step 5: Run** `bash tests/run.sh`, then `python3 -m pytest scripts/setup/tests -q` if present. Expected: 0 failed.
- [ ] **Step 6: Commit** the moved and edited paths; message `registry: repo vocabulary moves to leo-composition-root`.

### Task 3: One-row dependencies skills

**Files:**
- Modify: the 13 files `plugins/<plugin>/skills/<plugin>-dependencies/SKILL.md` (the `leo-admin` one lives under `skills/` after #160) and each plugin's `plugin.json` plus `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json` version.
- Test: case 34.

**Interfaces:**
- Consumes: Task 1 registry; Task 2 vocabulary skill.
- Produces: every non-registry plugin's table is exactly the one `registry` row from Global Constraints; the registry's table says "None".

- [ ] **Step 1: Add the failing check** `"every plugin depends only on leo-composition-root"` (counts table rows naming a module other than `leo-composition-root`; expected 0) and `"the registry depends on nothing"`.
- [ ] **Step 2: Run the fast check.** Expected: FAIL, 13 plugins listed.
- [ ] **Step 3: Rewrite the 13 tables** to the single row. Add one sentence to each skill: "To resolve 'the `<alias>` dependency', look the alias up in the registry; its row gives the target and whether it is required."
- [ ] **Step 4: Bump the 13 patch versions** in the three manifest locations; run the manifest test (case 07). Expected: versions match.
- [ ] **Step 5: Run `bash tests/run.sh`.** Expected: the star-layout assertions in case 33 now fail; rewrite them in Task 5, so for now keep them passing by allowing `leo-composition-root` in their allowed set.
- [ ] **Step 6: Commit** `git add` the 13 skills and manifests; message `plugins: one registry dependency each`.

### Task 4: Replace direct plugin names with alias words (batches)

**Files:**
- Modify, one batch per commit in this order: `leo-soft-skills`, `leo-constitution`, `leo-security`, `leo-guardians`, `leo-librarian`, `leo-prod-ops`, `leo-platform`, `leo-qa`, `leo-product`, `leo-dev-ex`, `leo-ctpo`, `leo-admin`. The file list per batch is the output of the scan below.
- Test: case 34 check `"no plugin outside the registry names another plugin or skill"` in report-only mode (prints hits, does not fail).

**Interfaces:**
- Consumes: registry aliases. A hit with no matching alias gets a new registry row first (Task 1 format), then the text change.
- Produces: per batch, zero hits for that plugin.

- [ ] **Step 1: Implement the scan** as a function `plugin_name_hits <plugin>` in case 34: for each file in the plugin outside `evals/`, `eval/` and its dependencies skill, report any other plugin name or any skill, agent or command name owned by another plugin. The allowlist is a plain-text file `tests/registry-name-allowlist.txt` with one `path|name` per line, seeded with harness-required names (agent `skills:` preload lines, hook scripts, templates) and the `leo-admin` commands.
- [ ] **Step 2: Run the scan on `main`.** Expected: about 44 hits across 8 plugins (the 2026-12-09 report).
- [ ] **Step 3: For each batch**, replace each hit with the alias word from the registry (for example "the `coder` dependency"), or add the alias to the registry first. Run the scan for that plugin. Expected: 0 hits. Run `bash tests/run.sh`.
- [ ] **Step 4: Commit per batch**; message `<plugin>: alias words instead of plugin names`. `leo-constitution` first cleans the three plugin names it carries.

### Task 5: Hard flip and docs

**Files:**
- Modify: `tests/cases/34-registry.sh` (report-only → failing); `tests/cases/33-composition-root-modules.sh` (delete the constitution-depends-on-nothing, soft-skills, star-layout and "at most constitution" assertions, replaced by case 34); `plugins/leo-composition-root/skills/leo-composition-root/SKILL.md` (Rules section); `ARCHITECTURE.md`; `README.md`; `FEATURE_MAP.md`; `CHANGELOG.md`; `CONTRIBUTING.md` if it describes dependencies.
- Test: full suite.

**Interfaces:**
- Consumes: Tasks 1 to 4.
- Produces: a hard-failing case 34 and docs that describe the registry-only layout.

- [ ] **Step 1: Make the name check fail the suite.** Run `bash tests/run.sh`. Expected: PASS, 0 failed, no allowlist entries beyond the seeded ones.
- [ ] **Step 2: Rewrite the docs**: the composition root's rule list ("Refer to yourself only" now includes "the registry is the only dependency"); `ARCHITECTURE.md` module-graph paragraph; README one-line description; changelog entry.
- [ ] **Step 3: Update the dependency chart artifact** to the final layout (separate from the repo; done by the lead, not the PR).
- [ ] **Step 4: Final checks:** `git grep -n "leo-constitution-repo-concepts" -- . ':!CHANGELOG.md'` prints nothing; `bash tests/run.sh` passes.
- [ ] **Step 5: Commit** the paths; open the draft umbrella PR note listing PR split from the spec.

## Self-review
- Spec coverage: registry table (Task 1), vocabulary move (Task 2), one-row dependencies (Task 3), alias words (Task 4), hard test and docs (Task 5), #160 first (Global Constraints).
- Interfaces: the `registry_rows` helper and `plugin_name_hits` are defined in Tasks 1 and 4 and used only there and in Task 5.

## Revision: hybrid capability and knowledge aliases (Task 6)
**Files:** `registry.md` (Type column, `-` Name for capability rows); each owning plugin's `<plugin>-dependencies` skill (`## Provides` table, `| Capability | Kind | Name |`); `tests/cases/34-registry.sh`; composition-root `SKILL.md` resolution steps; `ARCHITECTURE.md`, `CHANGELOG.md`.
- [ ] **Step 1:** rewrite case 34 checks first: capability rows have a Provides row in the owner and the target exists; knowledge targets exist; no alias twice. Expected: FAIL.
- [ ] **Step 2:** classify the 52 aliases (34 capability, 18 knowledge) as listed in the spec; rewrite `registry.md`; add the Provides tables to the owners.
- [ ] **Step 3:** update the resolution steps (registry, then the owner's Provides table).
- [ ] **Step 4:** full suite, commit, push to PR #161.
