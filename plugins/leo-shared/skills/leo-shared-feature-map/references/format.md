# Feature map format

One Markdown file. Paths are relative to the repo root, globs are allowed, no code is copied in.

## Header
```markdown
# Feature map

Verified at <short SHA> on <YYYY-MM-DD>. Built and updated with the feature-map skill.
Each entry is verified at its own commit. An entry whose paths changed since then is stale.

## Contents
- [<Feature>](#<anchor>) · …
```

## Repo facts (optional)
Right after the header, a short list of facts true for every entry: how routing works, where the API apps and entry points live, the default owner. An entry then names only what differs. At most 15 bullets.

## Entry
```markdown
## <Feature name in product words>

- **What:** one line a non-developer understands.
- **Surfaces:** routes and pages, per app.
- **Backend:** modules, handlers, jobs, listeners.
- **Data:** tables, key prefixes, streams, read models.
- **Events:** domain events it emits or consumes; tracking events by name.
- **Integrations:** external services it calls or receives from.
- **Specs:** e2e journey folders, critical-journey marks, key unit test folders.
- **Flags:** feature flags that gate it.
- **Terms:** the domain words agents must use for it, `term: meaning`, at most 5, one line each. Only words a newcomer would misname.
- **Owner:** the owner of the domain it belongs to, when one applies.
- **Entry points:** two to five files to read first.
- **Verified:** <short SHA> · <YYYY-MM-DD> · confidence high | medium | low
```

## Rules
- **One feature per entry, at most 15 lines.** A feature too big splits into sub-features.
- **Omit a field** that does not apply, instead of writing "none".
- **Low confidence** marks an entry built from names and structure without opening its entry points. Opening them raises it.
- **Shared section** at the end: UI primitives, shared packages, SDKs, infra stacks, each with one line and its path.
- **Unmapped section** last: folders no entry names, each with the reason.
