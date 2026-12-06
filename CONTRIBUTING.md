# Contributing

## What this repo is

One marketplace (`leo-local`) of Claude Code plugins, plus the same plugins packaged for
Hermes. The plugins are the product; this repo is where they live, are tested and are
released.

- `plugins/leo-coding-plugin/` — the generic coding plugin: 59 skills, 6 agents, hooks,
  rules, prerequisites and scripts.
- `plugins/leo-orchestration-helpers/` — optional: layer your personal orchestrator on a
  repo's own one.
- `plugins/leo-personal-life-harness/` — optional: personal-life tooling outside coding.

## The one architectural decision: policy and mechanism live apart

Every skill is split in two. The split is not cosmetic; it decides who owns a change.

| Layer | Where it lives | What it holds | Who changes it |
|---|---|---|---|
| **Policy** | `SKILL.md` | When to use the skill, the rules, the consent boundary, the output contract | A human, when the *standard* changes |
| **Mechanism** | `references/*.md` and `scripts/*` | The commands, the flags, the lookup, the fan-out | A human, when the *tooling* changes |

A rule is a statement about what must be true ("fix only new failures", "verification is
CI-only"). A mechanism is the thing that does it (`gh api .../check-runs`, the fan-out
mandate, `git push`). The policy never carries a command; the mechanism never carries a
rule.

**Why.** Three concrete payoffs:

1. **A standard change does not touch the tooling.** When the CI policy changes, you edit
   `leo-fix-ci/SKILL.md` and the diff is prose. When the CI tooling changes (a new `gh`
   flag, a different API), you edit the script and the diff is code. Neither diff can
   break the other.
2. **The model reasons over a smaller file.** `leo-fix-ci/SKILL.md` went from 9.6 KB to
   5.5 KB when its commands moved to `references/`. The always-loaded part of a skill
   should carry the rules, not the shell.
3. **Mechanics become testable.** A rule cannot be unit-tested; a script can. Moving the
   failing-job lookup out of the prompt and into `scripts/leo-ci-failures.py` turned an
   un-testable instruction into something with an exit code, three input modes and
   verifiable output.

**The rule of thumb.** If you can write it as a rule, it belongs in `SKILL.md`. If it is a
command, a flag, a query or an id, it belongs in a `references/` file or a `scripts/`
script. When a skill needs both, `SKILL.md` names the reference and the reference owns
the command.

### Skills with a script

The script lives **inside the skill**, in `scripts/`, not in the plugin's `bin/`. That is
what makes it portable: a skill and its script travel together, so the path
`scripts/<name>.py` is relative to the skill folder and resolves the same way in every
harness. Plugin-level `bin/` stays for scripts that are shared by several skills
(`leo-install.py`, `leo-add-rule.py`).

The script's path is written relative to the skill folder on purpose. Both harnesses
report the skill's directory when the skill loads (Claude Code shows the skill's file path,
Hermes reports `skill_dir` in the `skill_view` result), so `python3 <skill dir>/scripts/x.py`
resolves without a harness-specific variable.

## Two harnesses, one payload

The same plugin directory serves Claude Code and Hermes:

| File | Claude Code | Hermes |
|---|---|---|
| `.claude-plugin/plugin.json` | the manifest | ignored (Hermes skips `.claude-plugin`) |
| `plugin.json` (plugin root) | ignored | Agent Plugins v1 manifest |
| `skills/<name>/SKILL.md` | the skill | the skill, namespaced `leo-coding-plugin:<name>` |
| `hooks/hooks.json` | the hooks | the hooks (Claude's event names are translated) |
| `agents/*.md` | subagents | read by the orchestrator, which dispatches them |

Both manifests carry the same `name` and `version`. `tests/cases/07-marketplace-manifest.sh`
keeps them in step.

### Rules that keep one payload working in both

- **Frontmatter stays plain.** Line 1 `---`, line 2 `name:`, line 3 `description: Use
  when ...`, then the rest, then `---`. A plain YAML scalar may not contain `": "`, so a
  description with a colon in it is **reworded** (the colon becomes a dash or a comma),
  not quoted: `tests/cases/01` requires the unquoted `description: Use when ...` form.
- **`allowed-tools` is a comma-separated string**, never a YAML list.
- **`argument-hint` is quoted** when YAML would read it as a flow sequence (`[watch]`).
- **No harness-only variable in a shared path.** `${CLAUDE_PLUGIN_ROOT}` is Claude Code's
  plugin-root variable and Hermes does not substitute it. Use a path relative to the skill
  folder, or a variable both harnesses expand.

## Layout

```
plugins/leo-coding-plugin/
  .claude-plugin/plugin.json   Claude Code manifest
  plugin.json                  Hermes (Agent Plugins v1) manifest
  skills/<name>/
    SKILL.md                   the policy
    references/*.md            the mechanism, one level deep
    scripts/*                  the mechanism, executable
  agents/*.md                  subagents
  hooks/                       shell hooks + hooks.json
  rules/leo-core.md            the always-loaded core
  bin/                         plugin-level scripts shared by several skills
  prereqs/                     templates the bootstrap skill installs
  settings/                    the settings template
```

`docs/layout.md` has the full map and `docs/contributing/skill-skeletons.md` has the three
skill skeletons (rules, procedure, audit).

## Adding a skill

1. Pick the skeleton in `docs/contributing/skill-skeletons.md`.
2. `skills/<name>/SKILL.md`: name matches the folder; description starts with `Use when`.
3. Long or conditional material goes to `references/<topic>.md`; commands go to
   `scripts/` when they are worth running and testing.
4. Name concepts, not products, and keep the generic skills free of repo-specific values
   (`tests/cases/24` scans for product names; `tests/cases/26` checks the vocabulary).
5. List the skill in `docs/skills.md` (`tests/cases/20`).
6. Run `bash tests/run.sh`. All 372 checks must pass.

## Changing a rule

1. Find its **one home**: a rule lives in one file only (`tests/cases/21`).
2. If the rule needs a command, put the command in a `references/` file or a `scripts/`
   script and point at it from `SKILL.md`.
3. Add a test case under `tests/cases/` if the rule is machine-checkable.
4. Run `bash tests/run.sh`.

## Renaming things

Every rename gets a row in `archive/leo-renames.tsv` (`kind`, `old`, `new`, `mode`), then:

```bash
python3 archive/leo-apply-renames.py <path>... [--dry-run]
```

Run it on this repo and on every repo that vendors the plugin. `tests/cases/03` fails if
the dictionary has a rename that was not applied here.

Renaming the **plugin** also touches more than the manifest:

- `.claude-plugin/marketplace.json` (the name and the `source` path)
- `plugins/<plugin>/.claude-plugin/plugin.json` (the name)
- `tests/lib.sh` (`ROOT` points at the plugin folder; the whole suite breaks without it)
- the vendored-copy detection in `hooks/leo-prereqs.py` and `hooks/leo-lib.sh` (they match
  on the plugin's name and on `.agents/plugins/<plugin>/`)
- any other plugin that declares a dependency on it

## Tests

```bash
bash tests/run.sh
```

One file per section under `tests/cases/`, helpers in `tests/lib.sh`. The suite is fast
and must be green before a push.

## Releasing

1. Bump the version in both manifests (`plugins/<plugin>/.claude-plugin/plugin.json` and
   `plugins/<plugin>/plugin.json`); `tests/cases/07` checks the marketplace against it.
2. Add a `CHANGELOG.md` entry.
3. Commit and push; the plugin's own repo takes direct pushes, no PR.
