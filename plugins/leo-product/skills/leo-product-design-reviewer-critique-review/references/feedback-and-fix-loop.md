# Feedback capture and fix loop

Moved from SKILL.md sections 9 and 10; the numbering is kept.

## 9. Feedback capture (feeds the evals)

After the user acts on the report, append one line per finding to `evals/leo-product-design-reviewer-critique-review/feedback.jsonl` in the plugin's source checkout (an installed plugin's cache is lost on update; with no checkout use `~/.claude/leo-design-critique-review-feedback.jsonl`): `{"date","target","finding_id","rule","lens","severity","outcome"}` with outcome `accepted` (fixed or agreed), `rejected` (with `reason`), or `deferred`. When another review or the user later finds something this review missed, append `{"outcome":"missed", "lens", "rule", "summary"}`. This is how the skill learns; references/evals.md says how the data is used.

## 10. Fix handoff (only with `--fix` or when the user asks after the report)

This skill never edits source. It turns the report into a brief and `leo-eng` fixes.

0. Resolve blockers first: run `references/ask-user-blockers.md` — P0s, product
   decisions and structural blockers to 100/100 go to the user as questions
   before any fix is briefed.
1. Triage P0 → P1 → P2; P3 only if asked. Ask what needs a product decision,
   copy from the team, or contradicts a recorded decision, using
   AskUserQuestion (`references/ask-user-blockers.md`); defer only what the
   user defers.
2. Brief `leo-eng` per finding: location, exact value to change, craft-floor ID, acceptance check. Ask it for minimal fixes (CSS before structure), only files tied to a finding, before/after evidence, and a verified / best-effort / reverted class per fix.
3. Risk check, run by `leo-eng` every 5 fixes or after a revert: start 0%; +15% per revert; +5% per markup/component file; +1% per fix after the 10th; +20% for unrelated files. Above 20%: stop and ask (ask-user). Cap 30 fixes.
4. Repo git rules apply (commit only when they or the user say so). A claude.ai artifact is edited per its type's instructions and republished by whoever owns it.
5. Re-run the review on the affected screens in a fresh subagent and report the score delta. A fix loop that never re-scores independently can't claim an improvement.
