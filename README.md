# leo-core-plugin

Leo's TypeScript coding preferences, one skill per technology or topic, plus his working style.

Plugins in one marketplace (`leo-local`): `leo-core-plugin` (generic, `plugins/leo-core-plugin/`) plus optional add-ons (`leo-orchestration-helpers`, `leo-personal-life-plugin`). Repo values live in each repo (Plannix: `.claude/skills/leo-working-with-plannix/`), defined against the concepts in `leo-repo-concepts`. Slash names: `/leo-core-plugin:<skill>`.

## Install from the local checkout
```
claude plugin marketplace add <path-to-this-repo>
claude plugin install leo-core-plugin@leo-local --scope user
# optional add-ons
claude plugin install leo-orchestration-helpers@leo-local --scope user
claude plugin install leo-personal-life-plugin@leo-local --scope user
```
A local-path marketplace serves the working tree, so uncommitted edits go live; do not combine it with `--plugin-dir` for the same plugin.

## Try it
`claude --plugin-dir /path/to/leo-core-plugin`

## Docs
- [Architecture](ARCHITECTURE.md): why the plugin is shaped this way (the policy/mechanism split, one payload for two harnesses)
- [Contributing](CONTRIBUTING.md): how to work in this repo (add a skill, change a rule, rename, release)
- [Layout and layers](docs/raw_sources/layout.md): what lives where (hooks, skills, agents, lint, prerequisites, tests)
- [Skills and agents](docs/raw_sources/skills.md)
- [Repo values (`## Orchestrator` keys)](docs/raw_sources/repo-values.md)
- [Settings installer](docs/raw_sources/settings.md)
- [Companions and prerequisites](docs/raw_sources/companions.md)
- [Authoring skills](docs/raw_sources/contributing/skill-skeletons.md) and [rule to enforcer map](docs/raw_sources/enforcement.md): see both before adding a rule, hook or skill
- [Changelog](CHANGELOG.md)
