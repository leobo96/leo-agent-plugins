# Tests, evals and releasing

**TL;DR:** `bash tests/run.sh` is the one gate (frontmatter, manifests, hooks, vocabulary, docs, Grit, per-skill evals); every skill also has trigger cases for `claude plugin eval`; a release bumps the version in three places and adds a changelog entry.

## What it does

The plugins are text, so most bugs are text bugs: a description that never triggers, a reference that points nowhere, two files disagreeing, a manifest out of step. The suite catches these in seconds, locally; there is no CI. Evals check the other half: that a skill loads when it should and stays quiet when it should not.

## How it is built

- **Suite.** `tests/run.sh` sources one file per section from `tests/cases/` with helpers in `tests/lib.sh`. It must pass before a push. Pass a biome binary as the first argument to also run the Grit checks.
- **Notable cases.** 01 frontmatter shape, 03 renames fully applied, 07 marketplace and both manifests in step, 20 every skill listed in `docs/raw_sources/skills.md`, 21 one home per core rule, 22 size budgets, 23 references resolve, 24 generic skills name no product, 26 vocabulary keys have concept rows, 27 runs every skill eval, 29 capability wording instead of Claude tool and model names, 30 the guard contract.
- **Skill evals.** Each skill has `eval/<skill>-eval.sh`: frontmatter, references, script syntax, and a behavior smoke test when the skill has mechanics.
- **Trigger evals.** Each plugin has `evals/<skill>-fires/` (a prompt that must load the skill) and `evals/<skill>-skips/` (one that must not), each with `prompt.md` and graders.

## Flows

**Release**
1. Bump the version in `plugins/<plugin>/.claude-plugin/plugin.json`, `plugins/<plugin>/plugin.json` and `.claude-plugin/marketplace.json` (case 07 checks all three).
2. Add a `CHANGELOG.md` entry; a line naming an old name carries `<!-- renames-skip -->`.
3. Run the suite, commit and push.
4. Installed copies refresh only on a new version: a same-version plugin is not re-fetched.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `tests/run.sh`, `tests/lib.sh`, `tests/cases/`
- `plugins/*/skills/*/eval/`, `plugins/*/evals/`
- `.claude-plugin/marketplace.json`, `CONTRIBUTING.md`, `CHANGELOG.md`
