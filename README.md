# leo-guardians

Leo's guard plugin: SessionStart/PreToolUse/Stop hooks, workflow guards, and Biome GritQL lint plugins.

Plugins in one marketplace (`leo-local`): `leo-guardians` (`plugins/leo-guardians/`, hooks and Biome guard plugins). Settings and installers live in `scripts/setup/`. Repo values live in each repo (Plannix: `.claude/skills/leo-working-with-plannix/`), defined against the concepts in `leo-constitution-repo-concepts`.

## Install from the local checkout
```
claude plugin marketplace add <path-to-this-repo>
claude plugin install leo-guardians@leo-local --scope user
```
A local-path marketplace serves the working tree, so uncommitted edits go live; do not combine it with `--plugin-dir` for the same plugin.

## Try it
`claude --plugin-dir /path/to/leo-guardians`

## Docs
- [Architecture](ARCHITECTURE.md): why the plugin is shaped this way (the policy/mechanism split, one payload for two harnesses)
- [Contributing](CONTRIBUTING.md): how to work in this repo (add a skill, change a rule, rename, release)
- [Layout and layers](docs/raw_sources/layout.md): what lives where (hooks, skills, agents, lint, prerequisites, tests)
- [Skills and agents](docs/raw_sources/skills.md)
- [Repo values (the vocabulary keys)](docs/raw_sources/repo-values.md)
- [Harness mapping](docs/raw_sources/harness-mapping.md): capability words, install paths and the guard contract for harnesses other than Claude Code
- [Settings installer](docs/raw_sources/settings.md)
- [Companions and prerequisites](docs/raw_sources/companions.md)
- [Authoring skills](docs/raw_sources/contributing/skill-skeletons.md) and [rule to enforcer map](docs/raw_sources/enforcement.md): see both before adding a rule, hook or skill
- [Changelog](CHANGELOG.md)
