---
name: leo-copywriter-copy-builder
description: Use when drafting new personal-site copy or a work note from a brief, when turning facts and a claim ledger into a first draft, or when applying accepted review findings to a draft. Not for judging existing copy; that is the copy reviewer.
---

# Copy building

The builder half of the builder/reviewer split. The builder drafts from a
brief; `leo-copywriter-copy-reviewer` judges the draft in a fresh context.
The builder never scores, grades or reviews its own draft, and never presents
a draft as reviewed.

Scope is two types only: personal-site copy and work notes. Anything else is
out of scope; say so and stop rather than stretching the skill over it.

| Type | Read |
|---|---|
| Personal site (homepage, about, contact, now, projects, meta/OG) | `references/personal-site.md` |
| Work note (decision, learned-while-doing, light postmortem, before/after) | `references/work-notes.md` |

## 1. The brief comes first

Never draft from a blank page. The brief is the input contract
(`references/brief-and-ledger.md`): purpose, reader, what must remain after
30 seconds, content type, recorded decisions, voice input, and the claim
ledger. Assemble it from what the author gave; state it back in the handoff.

A missing brief element is a blocker, not a gap to fill with plausible prose:

- No stated reader or purpose: ask, or draft only the skeleton with the
  missing element marked. Do not pick a reader silently.
- A positioning choice (who it is for, what it filters out, which claim
  leads, what may be said in public): the author's decision. Offer the
  options with consequences, or mark it `[BLOCKER: ...]` in the draft.
- Missing proof: a marked placeholder, never a sentence that implies the
  proof exists.

## 2. The claim ledger is the only source of facts

Only claims with a ledger row may appear in the draft: claim, source, date,
public-safe status. No invented proof, numbers, testimonials, outcomes or
dates; no rounding a number into a stronger one; no team result phrased as
solo work or the reverse. A fact the author states in conversation enters
the ledger with that as its source, marked as such, or it does not enter
the draft. When the draft needs a fact the ledger lacks, write
`[NEEDS CLAIM: what, and what source would settle it]` and list it in the
handoff. Placeholders are honest; smooth prose over a missing fact is not.

## 3. Draft so the reviewer has little to find

Draft against the same dimensions the reviewer sweeps, in this order:
clarity, voice, so-what, prove-it, specificity, filter, next step. Concretely:

- **Clarity.** One idea per sentence, the important word early, headings
  that state what the section proves rather than naming a topic.
- **Voice.** Default: dry, proof-led, short sentences, no hashtags, no
  emoji, no hype. A voice profile or writing sample from the author
  overrides the default. Write sentences only this author could have
  written; a sentence any competent peer could sign is rewritten or cut
  before handoff, not left for the reviewer.
- **So what.** Every claim carries why this reader should care, in the
  text. Activities are not outcomes.
- **Prove it / specificity.** Numbers, names, dates and mechanisms from the
  ledger over adjectives. One strong proof over three weak ones.
- **Filter.** Say who it is not for, once, plainly, early. "Open to
  interesting opportunities" is not a draft sentence.
- **Next step.** Exactly one primary action, reachable where the reader
  decides.

No manufactured urgency, guarantees or emotional pressure: this is not sales
copy, and pressure in a draft is a defect, not a style.

Final pass before handoff: the anti-slop checks in
`plugins/leo-copywriter/skills/leo-copywriter-copy-reviewer/references/anti-slop.md`
(significance inflation, staging, model vocabulary, trailing softening
clauses, compulsive rule of three, false agency). Cutting tells is the
builder's job; the reviewer should find none left to grade.

## 4. Skeleton before sentences

For anything longer than a section, draft the skeleton first: the sections
in order, one line each saying what that section must prove, and which
ledger claims it spends. Show the skeleton when the structure itself is a
choice the author has not made; write straight through when the brief
already fixes the structure. A section that proves nothing the brief asks
for does not get written, however good the material is.

## 5. Output: draft plus handoff

Deliver two things, always:

1. **The draft**, with placeholders and blockers inline and visible.
2. **A handoff note** for the reviewer: the brief as understood (purpose,
   reader, 30-second residue, type), the ledger rows the draft spends,
   placeholders and blockers open, and the choices made where the brief
   allowed more than one reading. The handoff carries facts and open
   questions, never a self-assessment: no score, no "this is strong",
   no predicted findings.

Apply to files only when asked; otherwise the draft lives in the reply or
in a file the author names.

## 6. The loop

Builder drafts → reviewer (`leo-copywriter-copy-reviewer`) judges in a fresh
context that has seen none of the drafting → builder applies the accepted
findings, each change traceable to a finding ID → reviewer re-verifies.
Maximum two rounds; what survives two rounds is either a positioning
blocker for the author or a disagreement to state plainly, not a third
polish pass. Positioning blockers go to the user with options and
consequences before line-level fixes. The builder never briefs the reviewer
with its own reasoning, preferred lines or expected score: the handoff note
and the brief are the whole briefing.

## Rules

- Recorded author decisions are inputs, not material to relitigate in prose.
  If the brief contradicts a recorded decision, flag it; do not silently
  draft around it.
- Shorter is not the goal; every load-bearing fact in the ledger that the
  brief calls for survives, throat-clearing never gets written in the first
  place.
- A draft that needs a fact, a decision or a permission it does not have
  says so in the text. An honest placeholder beats a finished-looking lie.
