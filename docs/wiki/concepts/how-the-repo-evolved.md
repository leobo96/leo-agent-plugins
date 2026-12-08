# How the repo evolved

**TL;DR:** one personal coding plugin (first commit 3 November 2026) became twelve role-based plugins by 8 December, through an import of personal rules, coverage audits, a skill reorganization and a role-based plugin split.

## What it does

This page is the short history (the import and coverage reports carry no dates of their own), so a newcomer understands why names, folders and roles look the way they do. Each step below has a raw source with the full detail; those records are kept as written and are not updated.

## How it is built

```mermaid
timeline
  title From one plugin to a company of roles
  3 Nov : First commit, one personal coding plugin
  Undated : Personal rules imported (CLAUDE.md, rules, 171 feedback memories)
          : Reverse coverage audits (backend, frontend) and Grit rules for mechanical gaps
  30 Nov : Skills stress test (48 skills, conflicts and drift found)
  1 Dec : Navigation cleanup plan (README split, one eval convention, hook folders)
  7 Dec : Skill reorganization into clusters, then role-based plugins with leo-[plugin]-[skill] names
        : Organigram target state (tiers, head-of-product hub)
  8 Dec : Harness portability, evals for every skill, docs audit and wiki
```

- **Personal import.** Leo's `CLAUDE.md`, a Plannix rules file and 171 feedback memories were triaged into skills: 91 rules from the first import alone, ported with machine-specific detail trimmed. Rules tied to one app stayed in that app's repo.
- **Coverage audits.** Every Plannix backend and frontend rule was checked against the skills (missing, partial, covered). Rules that a machine could check became Grit lint rules with fixtures, or were marked hook-only when they need path or content scope.
- **Stress test.** A sampled read of 48 skills found contradictions and drift between the plugin and older `~/.claude` copies. It led to the one-home-per-rule test.
- **Reorganization.** Skills were first grouped into seven clusters, then split into plugins that mirror company roles: product (PM, design, eng and their reviewers), QA, security, platform, prodops, DevEx, librarian, soft skills. Every skill name carries its plugin; renames go through `scripts/leo-renames.tsv` so vendored copies in other repos update with one command.
- **Organigram.** The target state put `leo-ctpo` at Tier 2 and `leo-head-of-product` as the only channel inside the product team ([Org model](org-model.md)).
- **Gap analysis.** Each step of the use-case flowchart was mapped to a skill as covered, partial or gap, which drove new skills such as the PM reviewer and the merge gate.

## Flows

**Renaming anything** (skill, plugin, command, marketplace): add a row to `scripts/leo-renames.tsv`, run `python3 scripts/leo-apply-renames.py <paths>` here and in every repo that vendors the plugins; `tests/cases/03-rename-dictionary-is-fully-applied.sh` fails on an unapplied rename.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `CHANGELOG.md`: every change since the split
- `scripts/leo-renames.tsv`, `scripts/leo-apply-renames.py`
- Raw sources: `docs/raw_sources/personal-import/`, `docs/raw_sources/coverage/`, `docs/raw_sources/audit-2026-11-30-skills-stress-test.md`, `docs/raw_sources/superpowers/plans/2026-12-01-leo-plugin-reorg.md`, `docs/raw_sources/REORGANIZATION_PROPOSAL.md`, `docs/raw_sources/plugin-reorganization-plan.md`, `docs/raw_sources/plan-plugin-subfolder.md`, `docs/raw_sources/role-mismatch-audit-plan.md`, `docs/raw_sources/skill-use-case-gap-analysis.md`, `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md`
