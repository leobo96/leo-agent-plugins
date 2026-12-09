# Docs, wiki and shared skills

Three plugins every role leans on: the constitution holds the always-on behavior rules and the repo vocabulary, soft skills hold everyday helpers, and the librarian keeps the docs and this wiki.

## What it does

Some knowledge is not a role. How an agent should behave (ask before costly work, keep replies short, reflect at the end) applies to everyone. So do the repo's vocabulary, the feature map that tells an agent where things live, and the docs that explain the repo to people. These plugins hold that shared layer. Nothing depends on the librarian; it only reads.

## How it is built

The constitution, leo-constitution, has four skills. The agent behavior rules cover ambiguity, chat replies, helper agents, cost, scheduled work, and when to add a rule. Repo concepts is the vocabulary described in [Repo vocabulary](../concepts/repo-vocabulary.md). Engineer roles explains product and platform engineers, and the superpowers stand-ins cover for that plugin when it is absent.

Soft skills, leo-soft-skills, has seven. Every plugin also carries a generated skill that lists its dependencies, which these counts leave out. The feature map skill maintains `FEATURE_MAP.md` at the repo root, listing each feature's routes, modules, data, specs and terms. The rest are handoff, what's next, slide decks, dev servers, team messages and how to impersonate a role instead of spawning it. The manager playbook and manager onboarding, with the tech lead's longer procedures, now live in leo-router.

The librarian, leo-librarian, has two skills, and they decide where every document lives:

```mermaid
flowchart TD
  produced["Any document"] --> raw["docs/raw_sources: committed, append-only"]
  produced -.->|in progress| work[".docs: gitignored drafts"]
  raw -->|curated, with approval| wiki["docs/wiki: curated pages"]
  wiki --> viewer["docs/wiki/index.html"]
```

Docs governance puts every document in `docs/raw_sources/`, which is committed, or `.docs/`, which holds work in progress and is ignored by git. It also checks whether a raw source changed after the wiki page built from it, by commit order. Curate wiki reads the raw sources and the skills, proposes page changes, writes only after approval, and rebuilds the viewer with every page embedded so it opens from disk.

## Flows

### Curating the wiki
1. Pick a page, then gather its raw sources and skills.
2. Compare them with the page and propose the changes.
3. After approval, write the page and rebuild `index.html`.

## Where the code lives

*Verify against the live tree; this may be stale.*

- `plugins/leo-constitution/skills/`, `plugins/leo-soft-skills/skills/` and `plugins/leo-librarian/skills/`: the three plugins
- `plugins/leo-librarian/skills/leo-librarian-curate-wiki/scripts/leo-build-wiki-viewer.py`: the viewer build
- `FEATURE_MAP.md`, `docs/raw_sources/` and `docs/wiki/`: what they maintain
