# How the repo evolved

One personal coding plugin, first committed on 3 November 2026, became fourteen role-based plugins by 9 December. This is the short history of how, so the names and folders make sense.

## What it does

A newcomer meets names, folders and roles that only make sense in the light of how they got there. Each step below has a raw source with the full detail. Those records are kept as written and are not updated; the import and coverage reports carry no dates of their own, so they appear as undated.

## How it is built

| When | Step |
|---|---|
| 3 Nov | First commit |
| Undated | Personal rules imported, then coverage audits |
| 30 Nov | Skills stress test |
| 1 Dec | Navigation cleanup |
| 7 Dec | Role-based plugins and the organigram target state |
| 8 Dec | Harness portability and the wiki |

It started with an import. Leo's personal instructions, a Plannix rules file and 171 feedback memories were triaged into skills: 91 rules from the first import alone, ported with machine-specific detail trimmed. Rules tied to one app stayed in that app's repo.

Coverage audits followed. Every Plannix backend and frontend rule was checked against the skills and marked missing, partial or covered. Rules a machine could check became Grit lint rules with fixtures, or were marked hook-only when they need a path or content scope.

On 30 November a stress test read 48 skills and found contradictions, and drift between the plugin and older copies in the user's home folder. It led to the one-home-per-rule test described in [Policy and mechanism](policy-and-mechanism.md).

On 7 December the skills were grouped into seven clusters, then split into plugins that mirror company roles: product, QA, security, platform, product ops, DevEx, the librarian and soft skills. Every skill name now carries its plugin. The same day, the organigram set the target state: the tech lead at tier 2, and the head of product as the only channel inside the product team ([Org model](org-model.md)). A gap analysis mapped each step of the use-case flowchart to a skill as covered, partial or missing, which drove new skills such as PM review and the merge gate.

On 9 December the plugins were made independent. A plugin is a module and names only itself; what it needs from another it declares in a dependencies skill, with generic aliases. leo-constitution depends on nothing, the workers depend only on it and on leo-soft-skills, and only the tech lead knows them all. leo-composition-root lists which plugin provides what, a test rules out cycles, and leo-prodops became leo-prod-ops.

## Flows

### Renaming anything
Skills, plugins, commands and the marketplace are all renamed the same way. Add a row to `scripts/leo-renames.tsv`, then run `python3 scripts/leo-apply-renames.py <paths>` here and in every repo that vendors the plugins. A test fails on any rename that has not been applied.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `CHANGELOG.md`: every change since the split
- `scripts/leo-renames.tsv` and `scripts/leo-apply-renames.py`: the rename dictionary and its tool
- `docs/raw_sources/personal-import/` and `docs/raw_sources/coverage/`: the import and the audits
- `docs/raw_sources/audit-2026-11-30-skills-stress-test.md`: the stress test
- `docs/raw_sources/REORGANIZATION_PROPOSAL.md`, `docs/raw_sources/ORGANOGRAM_TARGET_STATE.md` and `docs/raw_sources/skill-use-case-gap-analysis.md`: the reorganization
