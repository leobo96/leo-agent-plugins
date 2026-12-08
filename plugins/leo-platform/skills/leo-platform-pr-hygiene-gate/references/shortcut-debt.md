# Shortcut debt ledger

Distilled from gstack (MIT) `retro` Step 11.5; a rewrite, not a copy. Use when the user knowingly accepts a simpler-than-complete option, and when a PR or periodic review needs to list what was cut.

## Leave a trail when a shortcut is accepted
Put one marker comment at the code site: `shortcut(<tracker-key or decision>): <what was simplified>. ceiling: <the load or case where it breaks>. upgrade: <the trigger to do the full version>.` The marker, not the chat, is the record. A shortcut with no upgrade trigger silently rots.

## Harvest
Grep the repo for the marker, excluding `.git`, dependencies, build output and the skill or doc files that only describe the convention. Discard hits that only document or test it. Zero hits is the healthy case, not a failure.

## Ledger
One row per real marker: `file:line, what was simplified. ceiling: X. upgrade: Y.`
- Marker with a tracker key: join it to that issue; the issue is the source of truth, never count both.
- Marker without a key: tag `unlinked`. Marker without an upgrade trigger: tag `no-trigger` (those are the ones that rot).
- End with `N markers, M with no trigger.` or `No shortcut debt. Clean ledger.`

Put the ledger in the PR body under a "Shortcuts" line when the diff adds a marker; propose a tracker issue for every `no-trigger` row.
