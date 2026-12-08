# Apply a confirmed placement

Per skill, after the user confirmed the plan:

1. Move: `git mv <source> plugins/<plugin>/skills/<skill-name>` (a rename to the plugin prefix needs `scripts/leo-renames.tsv` and the steps of `leo-dev-ex-command-to-skill-alias`).
2. Frontmatter: `name` equals the folder; `description` starts `Use when`, no `": "` inside; user-invoked skills carry `disable-model-invocation: true`.
3. Agents: add the skill to the `skills:` list of each consuming agent, only for skills that agent needs on every run; others stay on demand.
4. Alias: a user-invoked skill gets `plugins/leo-admin-commands/commands/<name>/SKILL.md` as `leo-dev-ex-command-to-skill-alias` step 3 describes.
5. Docs: mention the skill in `docs/raw_sources/skills.md` (test 20 requires it).
6. Verify: `source tests/lib.sh` then cases 01, 02, 03, 04, 20, 23, 25 of `tests/cases/`; all must pass.
7. Vendored third-party skill: fold = write `references/<topic>.md` in the target skill and link it from that SKILL.md; new = copy to `plugins/<plugin>/skills/<leo-name>`, rename `name` and folder to the convention, add a `leo-renames.tsv` row if needed, and keep upstream author and license in the frontmatter. Add an `eval/` for a new skill.
8. Vendored skills never ship `disable-model-invocation: true` or an alias command (see Guard rails); drop both when copying.
