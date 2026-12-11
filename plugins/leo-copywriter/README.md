# leo-copywriter

Leo's copywriting plugin, housed in `leo-agent-plugins` for now and intended
to move to its own repository later.

A builder/reviewer split, scoped to personal-site copy and work notes that
do not pretend to be citable articles. Each skill carries one reference per
content type.

## Skills

- `leo-copywriter-copy-builder` — drafts from a brief, never a blank page:
  purpose, reader, 30-second residue, recorded decisions, voice input and
  the claim ledger. Only ledger claims may appear in the draft; missing
  proof becomes a marked placeholder, missing positioning a blocker for
  the author. Output is the draft plus a handoff note (brief, claims spent,
  placeholders, choices). The builder never scores its own draft.
- `leo-copywriter-copy-reviewer` — one hard copy-review engine (diagnosis,
  seven sweeps, reader test, claim ledger, findings P0–P3, score).

## The loop

Builder drafts → reviewer judges in a fresh context that has seen none of
the drafting → builder applies the accepted findings, each change traceable
to a finding ID → reviewer re-verifies. Maximum two rounds; positioning
blockers go to the author with options and consequences before line-level
fixes.
