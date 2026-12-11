# Scoring and report

## Score

Seven sweeps, each graded 0–4: 4 genuinely strong, 3 holds with minor
findings, 2 partial, 1 mostly failing, 0 absent or wrong. Most real copy
lands between 14 and 22 of 28.

- **Copy score** = round(sweep total / 28 × 100).
- Any P0 caps the score at 59, whatever the sweeps say.
- A sweep with a P1 cannot grade above 2; a sweep with two or more P2 cannot
  grade above 3. P3 findings never move a grade.
- Show the arithmetic: the seven grades, the total, the cap if applied.
  Never round a score up into the next band.

Verdict bands:

| Score | Verdict |
|---|---|
| any P0, or under 50 | Blocked — do not publish |
| 50–69 | Rebuild — the diagnosis, not the sentences, is the problem |
| 70–84 | Publishable after the P1 fixes |
| 85–100, no P0/P1 | Publish |

Point edits are not scored. Audit and edit modes score the copy as found;
edit mode may add the expected score after the rewrite, labelled as expected.

## Report shape

In chat, in this order:

1. **Header:** content type, mode, diagnosis, reader as stated, voice input
   used, independent review or not, what was not available to check.
2. **Verdict and score:** band, score /100, the seven sweep grades, one-line
   reason.
3. **Reader test:** the 5-second and 30-second takeaways, quoted against
   what the type reference requires.
4. **Claim ledger:** the table, with unsourced and not-public-safe rows
   called out.
5. **Findings:** P0 first, each with ID, severity, sweep, quoted line, why it
   hurts this reader, concrete fix, confidence. Five to ten evidenced
   findings beat twenty vague ones.
6. **Rewrite** (edit mode only): the new copy, with before/after per changed
   section and the finding IDs each change answers.
7. **Decided, not graded down:** recorded author decisions the review
   respected.
8. **Blockers:** positioning questions for the author, asked with the
   ask-user capability before line-level fixes are applied. Each option states
   its consequence; an option that cannot move the score says so.
9. **Summary line:** "Copy review: <verdict>, score X/100, N findings
   (p0/p1/p2/p3), diagnosis <rebuild/restore/point edit>."

## Independence note

When the review ran in a fresh subagent, the header says so and the relaying
session adds at most a short disagreement note with evidence. When it did
not, the header says the same session wrote and reviewed, so the author can
discount the score accordingly.
