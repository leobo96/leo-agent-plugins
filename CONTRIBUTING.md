# Contributing

How to work in this repo. For *why* it is shaped the way it is, see
[ARCHITECTURE.md](ARCHITECTURE.md); for the full file map, see
[docs/raw_sources/layout.md](docs/raw_sources/layout.md).

## The repo

One marketplace (`leo-agent-plugins`) of fourteen Claude Code plugins under `plugins/<name>/`,
each also packaged for Hermes (a second `plugin.json` at the plugin root). What each plugin
holds is in [FEATURE_MAP.md](FEATURE_MAP.md); repo-wide tooling is in `scripts/` and `tests/`.

## Before you start

Read [docs/raw_sources/contributing/skill-skeletons.md](docs/raw_sources/contributing/skill-skeletons.md): every
skill is one of three kinds (rules, procedure, audit), and the skeleton tells you which
one you are writing.

The one rule that governs every skill: **a rule and the command that implements it do not
live in the same file.** `SKILL.md` holds rules, `references/` holds commands, `scripts/`
holds code. [ARCHITECTURE.md](ARCHITECTURE.md#decision-1-policy-and-mechanism-live-apart)
explains why.

## Adding a skill

1. `skills/<name>/SKILL.md`: the name matches the folder; the description starts with
   `Use when`.
2. Long or conditional material goes to `references/<topic>.md`; a command that is worth
   running and testing goes to `skills/<name>/scripts/`.
3. Name concepts, not products, and keep the generic skills free of repo-specific values
   (`tests/cases/24` scans for product names; `tests/cases/26` checks the vocabulary).
4. Add the skill to `docs/raw_sources/skills.md` (`tests/cases/20`).
5. Add `evals/<skill>/fires/` and `evals/<skill>/skips/` trigger cases in the plugin (see [Evals](#evals)).
6. Run `bash tests/run.sh`. Every check must pass.

## Changing a rule

1. Find its **one home**: a rule lives in one file only (`tests/cases/21`).
2. If the rule needs a command, put the command in a `references/` file or a `scripts/`
   script and point at it from `SKILL.md`.
3. Add a test case under `tests/cases/` if the rule is machine-checkable.
4. Run `bash tests/run.sh`.

## Frontmatter rules

These are enforced by the harness *and* by the repo's own tests, so they are not
optional:

- Line 1 `---`, line 2 `name:`, line 3 `description: Use when ...`, then the rest, then
  `---`.
- A plain YAML scalar cannot hold `": "`. If a description needs a colon, **reword it**
  (dash or comma) — do not quote it: `tests/cases/01` requires the unquoted
  `description: Use when ...` form.
- `allowed-tools` is a comma-separated string, never a YAML list.
- `argument-hint` is quoted when YAML would read it as a flow sequence (`[watch]`).

## Adding a hook or a script

- A **hook** is a shell script under `hooks/` wired in `hooks/hooks.json`. The scripts
  read a JSON payload on stdin and print a JSON decision; see
  `plugins/leo-guardians/hooks/leo-lib.sh` for the shared helpers.
- A **script** a skill calls lives in that skill's `scripts/` folder, so its path is
  relative to the skill folder and resolves the same way in every harness. Repo-wide tooling
  lives in `scripts/`; plugins have no `bin/`.
- Both are covered by `tests/cases/` checks; add one for a new behaviour.

## Renaming things

Every rename gets a row in `scripts/leo-renames.tsv` (`kind`, `old`, `new`, `mode`), then:

```bash
python3 scripts/leo-apply-renames.py <path>... [--dry-run]
```

Run it on this repo and on every repo that vendors the plugin. `tests/cases/03` fails if
the dictionary has a rename that was not applied here.

Renaming the **plugin** touches more than the manifest:

- `.claude-plugin/marketplace.json` (the name and the `source` path)
- `plugins/<plugin>/.claude-plugin/plugin.json` (the name)
- `tests/lib.sh` (`ROOT` points at the plugin folder; the whole suite breaks without it)
- the vendored-copy detection in `scripts/setup/leo-prereqs.py` and `plugins/leo-guardians/hooks/leo-lib.sh` (they match
  on the plugin's name and on `.agent-catalog/plugins/<plugin>/`)
- any other plugin that declares a dependency on it

## Tests

```bash
bash tests/run.sh
```

One file per section under `tests/cases/`, helpers in `tests/lib.sh`. The suite is fast
and must be green before a push. Pass a biome binary as the first argument to also run
the Grit checks.

## Evals

Every skill carries `eval/<skill>-eval.sh`: a standalone shell script (run it from any
cwd) that checks SKILL.md frontmatter, that every `references/` link resolves, and that
every file in `scripts/` passes a syntax check (`py_compile` for Python, `bash -n` for
shell, `node --check` for mjs). Skills with executable mechanics add a behavioral smoke
test — e.g. `leo-dev-ex-add-rule` asserts dry-run writes nothing, the real run applies,
and a re-run is idempotent; `leo-product-eng-reviewer-convention-audit` asserts it surfaces an added line from a
diff.

Case `tests/cases/27-skill-evals.sh` runs every `eval/*-eval.sh` and fails the suite on
any non-zero exit, so add an eval for every new skill and keep it in step with the skill's
mechanics.

Separately, each plugin's `evals/` folder holds behavior cases for `claude plugin eval`:
`<skill>/fires/` (a prompt that must load the skill) and `<skill>/skips/` (one that must not),
each with a `prompt.md` and graders. Cases are grouped one folder per skill because
`claude plugin eval` reads a single `evals/` directory per plugin.

## Releasing

1. Bump the version in both manifests (`plugins/<plugin>/.claude-plugin/plugin.json` and
   `plugins/<plugin>/plugin.json`) and in `.claude-plugin/marketplace.json`; `tests/cases/07`
   checks all three agree.
2. Add a `CHANGELOG.md` entry. A line that names an old name carries
   `<!-- renames-skip -->` so the rename script leaves it alone.
3. Commit and push; the plugin's own repo takes direct pushes, no PR.
