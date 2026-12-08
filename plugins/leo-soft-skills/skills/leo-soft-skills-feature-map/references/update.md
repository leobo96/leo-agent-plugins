# Keeping the feature map current

## Is an entry stale?
```bash
git log --oneline <entry's verified SHA>..HEAD -- <the entry's paths>
```
Git does not expand brace lists: a quoted `src/pages/{a,b}.tsx` matches nothing, and the entry looks current when it is not. Expand every `{a,b}` into one path per item, quote each path, pass them all after `--`. Keep `**` globs quoted.

No output means current. Any commit means stale: open its entry points, fix the paths and fields that changed, and set **Verified** to the current short SHA and date.

## When to check
- **Before planning or coding:** only the entries the task touches, not the whole map.
- **In the PR that changes a mapped path:** a new page, module, table, event, spec folder or flag updates its entry; a moved or deleted path updates or removes it; a new feature gets a new entry.
- **A renamed or new domain word** updates the entry's **Terms** in the same PR; a word used in code, copy or tracking under two names is fixed to the entry's term.
- **During review:** a diff that adds or moves a mapped path without updating the map is a finding.

## Full rebuild
Rebuild with `build.md` when more than about a third of the entries are stale, after a large restructure, or when the developer asks. Keep the old entries' names where the feature still exists.

## Using the map to search
- Start from the entry's **Entry points**, then search inside its listed paths.
- Widen to the whole repo only when the entry's paths do not explain the behavior; then fix the entry with what you found.
- A task that touches no mapped feature is reported as such, and its new paths are added to the map in the same PR.
