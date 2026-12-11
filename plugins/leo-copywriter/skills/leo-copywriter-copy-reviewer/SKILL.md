---
name: leo-copywriter-copy-reviewer
description: Use when reviewing, auditing or rewriting personal-site copy or a work note, when asked whether a line or section should stay, be cut or change, or when copy sounds generic, inflated or machine-written.
---

# Copy review

One review engine, one reference per content type. Scope is two types only:
personal-site copy and work notes. Anything else is out of scope; say so and
stop rather than stretching the engine over it.

| Type | Read |
|---|---|
| Personal site (homepage, about, contact, now, projects, meta/OG) | `references/personal-site.md` |
| Work note (decision, learned-while-doing, light postmortem, before/after) | `references/work-notes.md` |

The engine is shared: diagnosis, sweeps, reader test, claim ledger, findings,
score. The reference sets the reader, the job of the text and the type-specific
checks. Never duplicate engine rules into a type reference, and never judge a
type by another type's reference.

## Independence

A review anchored on the writing is worth little. When this session wrote or
already rewrote the copy, run the review in a fresh subagent that has seen none
of it: brief it with the copy, the content type, this skill's path, the voice
input and the recorded decisions. Never pass your own findings, scores or
preferred rewrite. Relay its report; add at most a short note on where you
disagree, with evidence.

## 1. Diagnose before touching a line

Classify the input, and state the diagnosis in the report:

- **Rebuild** — generic copy with no discernible voice or position. Reconstruct
  from the facts and the claim ledger; the existing sentences carry no weight.
- **Restore** — a real voice is present. Repair the failures, keep the author's
  argument, vocabulary, emphasis and deliberate omissions.
- **Point edit** — one line, word or section was named. Change only that plus
  the minimum connective tissue; return the changed lines with a reason. A
  point edit never becomes a page audit.

## 2. Mode

- **Audit** — report only. Findings, score and verdict; no rewritten copy, no
  edits to files.
- **Edit / rebuild** — findings first, then the rewritten copy with a
  before/after for every changed section. Apply to files only when asked.
- **Point edit** — as above; no score, no sweep table.

Default to audit when the ask is ambiguous between judging and fixing.

## 3. Reader test

Before the sweeps, write what the stated reader takes away at 5 seconds and at
30 seconds, from the text alone. If either answer is "a competent person in
this field", the copy has failed before style is discussed: that is a finding,
not a taste note. The type reference says what each answer must contain.

## 4. Seven sweeps

Run them in order, one dimension at a time, looping back when a later fix
breaks an earlier sweep. Detail and checks: `references/sweeps.md`.

1. **Clarity** — understood on first read, by the stated reader.
2. **Voice** — sounds like this author, not like the category.
3. **So what** — every claim answers why this reader should care.
4. **Prove it** — every claim is backed, or cut, or flagged unsupported.
5. **Specificity** — numbers, names, dates and mechanisms over adjectives.
6. **Filter** — the text says who it is not for, so the wrong reader leaves
   early and the right one recognises themselves.
7. **Next step** — one obvious action for the reader who stays.

There is no heightened-emotion sweep and no zero-risk sweep. This is not sales
copy: manufactured urgency, guarantees and emotional pressure are findings.

## 5. Claim ledger

Every number and load-bearing claim gets a ledger row: claim, source, date,
public-safe status (`references/claim-ledger.md`). Never invent proof, never
round a number into a stronger one, never let a rewrite launder an unsupported
claim into a vaguer one that still implies it. An unsupported claim is a
finding with a severity, not a rewrite opportunity.

## 6. Voice

Default voice: dry, proof-led, short sentences, no hashtags, no emoji, no hype
in the copy this skill produces. A voice profile or writing sample provided by
the author overrides the default; in restore mode the author's own text is the
profile. Clean but voiceless is a failure, not a pass. Final pass: run `references/anti-slop.md` over the result.

## 7. Findings, score, blockers

Severity: **P0** blocks publishing (false or unsupported claim, wrong reader,
confidential detail); **P1** major (reader test fails, no filter, no next
step, voice lost); **P2** minor friction; **P3** polish, noted, never graded.
Every finding: ID, severity, sweep, where (section and quoted line), what is
wrong, why it hurts this reader, the concrete fix, confidence.

Score /100 with the arithmetic shown, verdict bands and report shape:
`references/scoring-and-report.md`. Any P0 caps the score and blocks.

Positioning blockers — who the text is for, what it must filter out, which
claim leads, what may be said in public — are the author's decisions, not the
reviewer's. Put them to the user with the ask-user capability after the report and
before line-level fixes, each option with its consequence. A blocker the
reviewer cannot close alone is a question, not a line in the report.

## Rules

- Judge the text against its stated reader and job, never against a generic
  idea of good copy.
- A sentence that only signals importance, without adding a fact, is cut or
  flagged; it is never polished into a better-sounding signal.
- Shorter is not the goal. Every load-bearing fact survives; throat-clearing,
  restatement and softening clauses do not.
- Recorded author decisions are not graded down. List them as decided.
