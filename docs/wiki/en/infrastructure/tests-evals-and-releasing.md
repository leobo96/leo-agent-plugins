# Tests, evals and releasing

One command is the only gate: it checks frontmatter, manifests, hooks, vocabulary, docs, lint rules and each skill's own eval. A release bumps the version in three places and adds a changelog entry.

## What it does

The plugins are text, so most bugs are text bugs: a description that never triggers, a reference that points nowhere, two files that disagree, a manifest out of step. The suite catches these in seconds, locally; there is no CI. Evals check the other half: that a skill loads when it should, and stays quiet when it should not.

## How it is built

`bash tests/run.sh` runs one file per section from `tests/cases/`, with shared helpers in `tests/lib.sh`. It must pass before a push. Pass a Biome binary as the first argument to run the Grit checks too.

The cases cover the skill frontmatter, renames being fully applied, the marketplace and both manifests staying in step, every skill being listed in the skills index, one home per core rule, size budgets, references that resolve, generic skills that name no product, vocabulary keys with concept rows, capability wording instead of Claude tool and model names, and the guard contract. One case checks composition: every plugin has its own dependencies skill, every alias used is defined there, the base plugins depend at most on the constitution, the workers only on the constitution and soft skills, and there are no cycles between modules. One case runs every skill's eval.

Every skill has its own eval script in its `eval/` folder. It checks frontmatter, references and script syntax, plus a behavior smoke test when the skill has scripts. Every plugin also has trigger evals for `claude plugin eval`: a prompt under `evals/<skill>-fires/` that must load the skill, and one under `evals/<skill>-skips/` that must not.

## Flows

### Releasing a plugin
1. Bump the version in the plugin's `.claude-plugin/plugin.json`, its root `plugin.json` and `.claude-plugin/marketplace.json`; a test checks all three agree.
2. Add a `CHANGELOG.md` entry. A line that names an old name carries `<!-- renames-skip -->`.
3. Run the suite, commit and push.

Installed copies refresh only on a new version, because a plugin with an unchanged version is not fetched again.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `tests/run.sh`, `tests/lib.sh` and `tests/cases/`: the suite
- `plugins/*/skills/*/eval/` and `plugins/*/evals/`: skill and trigger evals
- `.claude-plugin/marketplace.json`, `CONTRIBUTING.md` and `CHANGELOG.md`: the release files
