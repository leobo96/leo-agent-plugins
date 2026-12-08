# Engineering decisions (ADR) and doc drift

Adapted from addyosmani/agent-skills `documentation-and-adrs` (MIT). Where a doc lives is `SKILL.md`; this covers what an engineering decision record holds and how to tell a doc is stale.

## Engineering decision records
Write one for a decision that is expensive to reverse: a framework or major dependency, a data model or persisted shape, an auth strategy, an API or event contract, an infrastructure or hosting choice. UI choices that go through a vote follow the repo's UI decision process, not this.

- **Match the repo's convention first.** Look for an existing decisions folder, its file naming and its headings (`git ls-files '*decisions*'`) and continue that scheme; never start a second one. Only with none, use `<decisions folder>/YYYY-MM-DD-<slug>.md`.
- **Headings:** Status (Proposed, Accepted, Superseded by `<file>`, Deprecated), Date, Context (the constraints that forced a choice), Decision, Alternatives considered (each with why it was rejected), Consequences (good and bad, and what becomes harder).
- **Never delete or rewrite an old record.** A changed decision is a new record that names the one it supersedes; the old one gets its Status line updated and nothing else.
- **Write it when the decision is made**, in the same PR as the first change that depends on it, not afterwards.
- **A change log is appended, never rewritten.** When you correct a doc that keeps one, add a dated entry saying why it changed.

## Is this doc stale? Decide from version control
A doc reads as authoritative however old it is. Compare the last commit that touched the doc with the last commit that touched the code it describes:

```bash
doc_path=<doc>; code_path=<code path it describes>
code=$(git log -1 --format=%H -- "$code_path"); doc=$(git log -1 --format=%H -- "$doc_path")
if [ -z "$code" ] || [ -z "$doc" ]; then echo "can't tell: no commit touches one of the paths"
elif [ -f "$(git rev-parse --git-path shallow)" ]; then echo "can't tell: shallow clone, history is cut"
elif [ "$code" = "$doc" ]; then echo "current: changed together"
elif git merge-base --is-ancestor "$doc" "$code"; then echo "stale: code changed after the doc"
elif git merge-base --is-ancestor "$code" "$doc"; then echo "current: doc changed after the code"
else echo "can't tell: history is not ordered"; fi
```

- **"Can't tell" is an answer.** Divergent branches, a rebase or a shallow clone leave the order unknown: report it as such, never as current.
- **Newer code than doc is a candidate, not proof.** A formatting change or a rename also moves the code commit: read the diff before calling the page wrong.
- **Check the claim, not only the date.** A doc newer than its code can still be wrong; the curate-wiki process verifies each claim against its source.
