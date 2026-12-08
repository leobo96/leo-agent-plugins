---
name: leo-dev-ex-cut-text
description: Use when text must get shorter without losing a fact - a skill, agent prompt, CLAUDE.md block, README, doc or bloated reply that is too long, or a length check rejected it.
---
# Cut text

Shorten to the fewest words that keep every load-bearing fact. Cut the existing text; never rewrite from scratch, because a rewrite loses facts.

## Limits (prose only)

| Measure | Default |
|---|---|
| Sentence | 25 words |
| Average sentence | 15 words |
| Whole reply | 200 words |
| Question line | 25 words |

Code fences, inline code, paths, URLs, headings, table rows and blockquotes do not count. The repo's own limits override these.

## Cut

- Rationale for a rule the reader already accepted.
- Restatement: say it once, in the strongest place.
- Transitions ("that said", "worth noting"), self-narration ("I checked", "let me"), hedges ("generally", "somewhat").
- Clauses after a dash that only soften the previous clause.
- Extra examples: one proves the shape.

## Keep

- Measured facts with their numbers.
- Refusals and boundaries, never softened; one reason per boundary when the boundary is the point.
- Counterintuitive traps that look like they work but do not.
- Exact command shapes, flags and literal strings.

## Moves, biggest first

1. Turn enumerated prose into a table.
2. One fact per line.
3. Lead with an imperative verb.
4. Delete a paragraph's first sentence; it is usually throat-clearing.
5. Merge a caveat into its claim, or drop it. A caveat never gets its own sentence.

## Method

1. Measure: line count and longest sentence.
2. Cut the existing text with the moves above.
3. Diff the fact set: every fact going in comes out. A cut that loses a fact is a rewrite.
4. Measure again; report both sets of numbers.

Trimming a file: keep code blocks, paths and exact flags intact; check the limits by hand.
