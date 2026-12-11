# Seven sweeps

Run in order. After each sweep, loop back and confirm earlier sweeps still
hold. A sweep produces findings, not silent edits: in audit mode nothing is
rewritten, in edit mode every change traces to a finding.

## 1. Clarity

- The stated reader understands each sentence on first read, without the
  author's context. Jargon the reader does not use is a finding; jargon the
  reader does use is a filter and stays.
- One idea per sentence, the important word early. Noun strings and stacked
  subordinate clauses get split or cut.
- Headings say what the section proves, not what it is about. "Experience" is
  a label; a heading that carries a claim can be checked.
- Test: paraphrase each paragraph in five words. A paragraph that cannot be
  paraphrased has no point yet.

## 2. Voice

- Compare against the voice input (profile, sample, or the text itself in
  restore mode). Flag sentences any competent peer could have written.
- Rhythm varies; three same-length sentences in a row read as generated.
- One real stance or reaction where it fits. Neutral everywhere is its own
  tell.
- In restore mode, the author's odd word choices are presumed deliberate.
  Flag only what reads as accident, and say why.

## 3. So what

- For every claim, ask "why should this reader care?" The answer must be in
  the text, not in the author's head.
- Features and activities are not outcomes. "Led the migration" needs what
  changed for users, the team or the business.
- A section whose so-what duplicates another section's is cut or merged;
  restatement in a stronger place beats repetition.

## 4. Prove it

- Every load-bearing claim maps to a claim-ledger row
  (`references/claim-ledger.md`). No row, no claim.
- Proof means a number with a source, a named artefact, a date, a before and
  after. Adjectives ("extensive", "deep", "proven") are claims without proof.
- One strong proof beats three weak ones. Weak proof next to strong proof
  dilutes both; cut the weak.

## 5. Specificity

- Replace categories with instances: not "various tools" but the tools, not
  "significantly faster" but the two numbers.
- Dates over durations when the reader may check ("since 2023", not "for
  years"). Durations rot; dates do not.
- Specificity that cannot be sourced goes to the ledger as unsupported, never
  into the text as colour.

## 6. Filter

- The text names who it is not for, in terms of work, not worth: the kind of
  role, project, reader or problem the author does not want.
- A filter that excludes nobody is decoration. "Open to interesting
  opportunities" filters nothing and is a finding.
- Filtering is stated once, plainly, early enough that the wrong reader stops
  reading. It is never an apology and never a boast.

## 7. Next step

- Exactly one primary action for the reader who stays: write, read the note,
  see the project. Secondary links may exist; a second primary action is a
  finding.
- The action is reachable without hunting: contact route, link or reply path
  is present where the decision to act happens, not only in a footer.
- No manufactured urgency, no guarantee, no emotional pressure. If the next
  step needs pressure to work, the earlier sweeps failed.

## Anti-slop pass

Last, over the final text only: the plain-voice checks of the
`references/anti-slop.md` pass. Findings from this pass are P2 at most unless
they also fail an earlier sweep; surface cleanliness never raises a score
that the sweeps did not earn.
