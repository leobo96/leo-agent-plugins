# Generic check

Run on every skill before it is scored for placement. A skill that fails is made generic first, or flagged repo-specific. Report each finding as `file:line | kind | fix`.

## 1. Vocabulary technique (concepts, not products)
Source of truth: `plugins/leo-constitution/skills/leo-composition-root-repo-concepts/references/concepts.md`.
1. List the keys the skill already uses (backticked concept names) and check each exists in the table.
2. Grep `SKILL.md` and `references/` for product and tool names, repo-specific branches and paths, tracker and team names, person names, hosts and ids. Map each hit to a concept key. No key fits: propose a new row (second consumer rule: add it when a second skill needs it, else keep the value in the repo's overlay skill).
3. Replace the hit by its key in backticks. Move the example to the concept table, never into the skill.
4. Open the skill with the keys it needs on one line, so the undefined-key protocol runs before any work.
5. Attribution of a vendored source (author, license) stays, in `NOTICE.md` or the frontmatter. Nothing else may name a product.

## 2. Policy/exec refactor (`leo-dev-ex-skill-policy-exec-refactor`)
1. **Policy stays in `SKILL.md`:** when to use, rules, consent boundary, output contract, guard rails. If it reads as a rule, it stays.
2. **Mechanism moves out:** every shell invocation, flag, query, id and inline path goes to `references/<topic>.md` (procedures) or `scripts/` (code with exit codes and structured output). `SKILL.md` says when to read each reference.
3. Each reference pointer names its trigger: "before X, read `references/y.md`".
4. `SKILL.md` stays at or under 9.5 KB (9,728 bytes). Over it: move mechanics out, not rules.
5. The refactor never changes what the skill does.

## Outcome per skill
- **Generic:** no product names, mechanics out of `SKILL.md`. Continue to scoring.
- **Fixable:** apply the replacements and the move after the user confirms the plan, then score.
- **Repo-specific:** the skill holds values or rules the vocabulary cannot express (a product's own screens, copy, domain data). It does not belong in a `leo-*` plugin: leave it in the repo, or keep only its generic core and move the rest to the repo's overlay skill. Ask the user which.
