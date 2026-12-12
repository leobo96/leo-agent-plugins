# Add one rule — policy

Add a single rule as one bullet to the skill that owns it. Mechanics and
exact invocations: `references/add-rule-execution.md`, script
`scripts/leo-add-rule.py`.

## Steps

1. **Pick the target.** List the skills and the `##` headings of the best
   match.
   - A rule of the user's general preference goes to a `leo-*` skill. The
     script edits the plugin source (set `LEO_PLUGIN_DIR` to the plugin
     checkout when running from the vendored copy) and the repo's vendored
     copy, so they stay identical.
   - A rule specific to this repo goes to a repo-only skill under
     `.agent-catalog/skills/` (for example `<repo>-conventions`), never to a
     `leo-*` skill.
   The rule is one imperative bullet in the skill's voice: bold lead phrase,
   then the why in one clause, no history, at most 2 lines.
2. **Extend before adding.** If a similar bullet already exists, extend it
   without asking (the user chose this 7 of 7 times); ask only when no
   section fits.
3. **Dry-run and show the result** (`references/add-rule-execution.md`
   step 3). A clean dry-run is the confirmation for this mode.
4. **Apply** by running again without `--dry-run` straight away. It edits
   files only and never stages or commits.
5. **Fold into the current PR?** When the rule was added during another
   task, ask via ask-user whether to fold it into that task's PR (the repo
   copy lands uncommitted and otherwise ships separately or gets forgotten).
6. **Report** the files changed. Remind that the repo copy still needs the
   user's own commit, and that a matching Grit rule or hook is a separate
   step (`leo-dev-ex-find-enforcement-opportunities`).

## Also covers

- **Apply PR review comments:** when a PR has new review comments to apply,
  read `references/apply-pr-comments.md` — each general rule it extracts
  comes back through this mode, one bullet at a time.
