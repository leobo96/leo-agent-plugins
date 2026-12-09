---
name: leo-librarian-docs-governance
description: Use when auditing that every doc produced is saved in docs/raw_sources/ (committed) or .docs/ (gitignored working docs) as the source of truth, and that the curate-wiki process reads from raw_sources to keep the wiki updated.
disable-model-invocation: true
---

# Librarian — docs governance

Two doc locations share responsibility:

- **`docs/raw_sources/`** — committed source of truth. Every published doc (markdown page, diagram spec, audit, plan, proposal, changelog note, skill doc) lives here first. Nothing goes to the wiki, the site, or any agent-facing doc without a raw_sources counterpart.
- **`.docs/`** — gitignored working docs. In-progress plans (`plans-local/`), specs-in-progress, scratch notes, session artifacts. Never committed; never a source of truth for the wiki or agents.

A doc that exists only on a wiki page, in a chat message, or in a skill's inline text is considered lost — it must be captured in one of the two locations above.

## Scope

This skill governs **where docs live** and **how the wiki is kept current**. It does not govern what a doc says — that is the owning skill's domain.

## Rules

### 1. Raw sources first for committed docs
Every committed doc — an ORGANOGRAM, an audit, a proposal, a committed plan, a changelog note, a skill doc — is saved under `docs/raw_sources/` before it is referenced anywhere else.

### 2. `.docs/` for in-progress work only
In-progress work (plans being drafted, specs being written, session scratchpads) lives under `.docs/`. `.docs/plans-local/` is the default plans folder per the `leo-constitution` module (repo-concepts) (gitignored, never committed). A doc graduates from `.docs/` to `docs/raw_sources/` when it is ready to be published or referenced by other skills.

### 3. Wiki reads from raw_sources, never the reverse
The curate-wiki agent (`leo-curate-wiki` command) reads from `Wiki raw sources` (the `docs/raw_sources/` folder per the `leo-constitution` module (repo-concepts)) and writes to the `Wiki directory`. The wiki is derived output; raw_sources is the input. The curate-wiki agent never reads `.docs/` — only committed raw_sources — and never writes back into raw_sources to "fix" a doc.

### 4. Migrate strays
When a doc is found outside both `docs/raw_sources/` and `.docs/` (on a wiki page, in an agent file, in a CLAUDE.md note), the librarian copies it into `docs/raw_sources/` under an appropriate subfolder, then the owning skill updates its references to point at the raw_sources path.

### 5. No duplication
A committed doc lives in `docs/raw_sources/` once. Multiple wiki pages or agent files may reference it, but they link to the raw_sources path; they do not copy its body.

## Role of the curate-wiki agent

The curate-wiki agent owns the read-from-raw_sources → write-to-wiki direction:
- Reads `Wiki raw sources` (`docs/raw_sources/`) to find what is new or changed
- Reads the current wiki page to find what is stale
- Proposes article edits (diff with before/after) and index-file updates
- Only writes after explicit approval
- Never auto-writes; never writes into raw_sources; never reads from `.docs/`

## Output

When asked to audit docs governance:
1. List every committed doc under `docs/raw_sources/` grouped by subfolder
2. List every in-progress doc under `.docs/` grouped by subfolder
3. Flag any doc referenced from a wiki page or agent that has no raw_sources counterpart
4. Propose a migration: copy the stray doc into `docs/raw_sources/`, then update the referencing file to point at it
5. Flag any wiki page whose raw_sources counterpart has changed since the page was last curated — that page needs re-curation by the curate-wiki agent. Decide by commit order (`references/adr-and-drift.md`), and report an undeterminable order as "can't tell", not as current
6. Flag any `.docs/` doc that has been static long enough to graduate to `docs/raw_sources/`

## Related

- the `leo-constitution` module (repo-concepts) — defines `Wiki directory`, `Wiki raw sources`, `Wiki index file`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths`, and `Plans folder` (`.docs/plans-local/`)
- `leo-curate-wiki` — the curate-wiki command that performs the read-from-raw_sources → write-to-wiki cycle
- the `leo-prodops` module (write-support-articles) — writes support-center articles (a different output channel; its sources also live in raw_sources)


After a release, to find what the docs now miss: read `references/release-coverage-map.md`.

Engineering decision records (ADR shape, supersede never delete) and the git-order check for a stale doc: `references/adr-and-drift.md`. Audit step 5 below uses that check.
