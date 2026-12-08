# Docs, wiki and shared skills (leo-librarian, leo-soft-skills, leo-constitution)

**TL;DR:** three plugins every role leans on: the constitution (always-on behavior rules and the repo vocabulary), soft skills (feature map, playbook, handoff, slides, dev servers, team messages) and the librarian (docs governance and this wiki).

## What it does

Some knowledge is not a role. How an agent should behave (ask before costly work, keep replies short, reflect at the end) applies to everyone. So do the repo's vocabulary, the feature map that tells an agent where things live, and the docs that explain the repo to people. These plugins hold that shared layer. Nothing depends on the librarian; it only reads.

## How it is built

**Constitution** (`leo-constitution`): `…-agent-behavior-rules` (ambiguity, chat replies, subagents, cost, scheduled work, when to add a rule), `…-repo-concepts` (the vocabulary, see [Repo vocabulary](../concepts/repo-vocabulary.md)), `…-engineer-roles` (product vs platform engineer), `…-superpowers-stand-ins`.

**Soft skills** (`leo-soft-skills`): `…-feature-map` (root `FEATURE_MAP.md`: each feature's routes, modules, data, specs and terms), `…-manager-playbook` and `…-manager-onboard` (the tech lead's long steps), `…-handoff`, `…-whats-next`, `…-create-slides-artifact`, `…-dev-servers`, `…-write-team-messages`.

**Librarian** (`leo-librarian`):

```mermaid
flowchart LR
  produced["Any produced doc"] --> raw["docs/raw_sources/<br/>committed, append-only"]
  produced -.in progress.-> work[".docs/<br/>gitignored working docs"]
  raw -->|curate-wiki, approved| wiki["docs/wiki/<br/>curated pages"]
  wiki --> viewer["docs/wiki/index.html<br/>opens from disk"]
```

- `leo-librarian-docs-governance`: every doc lives in `docs/raw_sources/` (committed) or `.docs/` (in-progress, gitignored); checks raw-source drift against wiki pages by commit order.
- `leo-librarian-curate-wiki`: reads raw sources and the skills, proposes page changes, writes only after approval, and rebuilds the viewer with every page embedded.

## Flows

**Curating the wiki:** pick a page → gather its raw sources and skills → diff against the page → propose → approve → write → rebuild `index.html`.

## Where the code lives

*Verify against the live tree; this may be stale.*
- `plugins/leo-constitution/skills/`, `plugins/leo-soft-skills/skills/`, `plugins/leo-librarian/skills/`
- `plugins/leo-librarian/skills/leo-librarian-curate-wiki/scripts/leo-build-wiki-viewer.py`
- `FEATURE_MAP.md`, `docs/raw_sources/`, `docs/wiki/`
