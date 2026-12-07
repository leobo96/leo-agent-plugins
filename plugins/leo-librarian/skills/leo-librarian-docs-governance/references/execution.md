# Docs governance execution

## Audit both doc locations

```bash
# Committed docs (source of truth)
echo "=== docs/raw_sources/ ==="
find docs/raw_sources/ -type f | sort | awk -F/ '{print $2"/"$3}' | sort | uniq -c | sort -rn

# Gitignored working docs
echo "=== .docs/ ==="
find .docs/ -type f 2>/dev/null | sort || echo "no .docs/ yet"
```

## Find strays (docs referenced but missing from both locations)

```bash
# Grep for docs/raw_sources references across the repo
grep -rhoE 'docs/raw_sources/[a-z0-9./-]+\.md' --exclude-dir=.git . | sort -u

# Grep for .docs references across the repo
grep -rhoE '\.docs/[a-z0-9./-]+' --exclude-dir=.git . | sort -u
```

Compare both inventories against what actually exists on disk. Anything referenced but missing from its location is a stray to migrate.

## Migrate a stray doc

1. Copy the doc body into `docs/raw_sources/<appropriate-subfolder>/<name>.md` if it is a committed doc, or into `.docs/<subfolder>/` if it is in-progress work.
2. Update every referencing file (wiki page, agent, skill, CLAUDE.md) to point at the correct path.
3. The old location is left as a stub pointing to the new path, or removed if nothing references it.

## Graduation from `.docs/` to `docs/raw_sources/`

A doc under `.docs/` graduates to `docs/raw_sources/` when:
- It is ready to be published or referenced by other skills
- It outlives the session that created it
- Another skill needs to link to it

Copy the `.docs/` doc into `docs/raw_sources/` under an appropriate subfolder, update all references, and remove the `.docs/` copy.

## Flag a wiki page for re-curation

Compare each wiki page's `last curated` marker (or file mtime) against the mtime of its `docs/raw_sources/` counterpart. If the raw_sources file is newer, the wiki page is stale — propose re-curation through the curate-wiki command.

## curate-wiki cycle (the agent's loop)

1. **Scope.** `leo-curate-wiki` with no argument lists the wiki and index; skims `docs/raw_sources/`; proposes which page to curate.
2. **Gather.** Read the current wiki page, the raw_source files for the domain, and external-source facts.
3. **Diff.** Find what is new, changed, contradicted or stale in `docs/raw_sources/` vs the wiki page.
4. **Propose.** Show article edits (before/after) and any index-file path update.
5. **Approve, then write.** After explicit approval, write the article and update the index file.

The curate-wiki agent never writes into `docs/raw_sources/`; it only reads from it. It never reads from `.docs/` — only committed docs enter the wiki.
