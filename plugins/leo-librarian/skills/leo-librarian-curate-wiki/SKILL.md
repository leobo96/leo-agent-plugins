---
name: leo-librarian-curate-wiki
description: Use when asked to curate or refresh a repo's LLM wiki from its raw sources, writing each article change directly and reporting a before and after summary. Optional domain or page argument, else the most stale page. Paths come from the repo's wiki keys.
disable-model-invocation: true
---

# Curate wiki

Maintain the curated knowledge wiki. On demand only; no approval step: write the change, then report what changed. Announce: "Curating the wiki from raw sources." Keys come from the repo's vocabulary (the `repo-vocabulary` dependency): `Wiki directory`, `Wiki index file`, `Wiki raw sources`, `Wiki language`, `Wiki layout`, `Wiki external sources`, `Wiki protected paths`. An unset `Wiki directory` or `Wiki raw sources`: say so and stop.

## Audience
Humans are the primary readers, agents secondary. Write for a new engineer or PM orienting themselves: lead with narrative and the why, use a Mermaid diagram where a flow or structure is clearer shown than listed, keep paragraphs readable. Code pointers help a person find their way; cite the handful that matter, not every file.

## Layers (do not confuse)
- **Output** (you write directly): the `Wiki directory`, laid out as a guided learning path per `Wiki layout`, in the `Wiki language`.
- **Raw input** (you read): the `Wiki raw sources`: messy, overlapping, append-only human docs.
- **External sources** (you read, never write): the `Wiki external sources` (a code graph that may be stale, the repo's enforced rules). Link to a rule, never restate it.
- Never read personal memory or raw source code (trust the graph for code facts). Never move or write the `Wiki protected paths`.

## Page contract
- Every article opens with a standfirst: one or two full sentences under the title, with no label. The writing rules (no bold-label lists, code font only for literals, sentence case, no em dashes) are in `references/page-style.md`.
- A domain article puts product and engineering together, in this order: what it does (product context, no code), how it is built (narration, plus a diagram when it clarifies the flow), flows (name, entry point, purpose, steps with source paths), where the code lives (the few paths that matter, with a "verify against the live tree; may be stale" disclaimer).
- Concept articles are cross-cutting mental models; infrastructure articles are cross-cutting technical concerns.
- The exact headings and folder names are in the `Wiki layout` reference.

## Process
1. **Scope.** An argument names a domain: curate that page. Otherwise list the wiki and its index file, skim the raw sources, and propose which page to curate (new or most stale).
2. **Gather.** Read the current page, the raw-source files for the domain and the relevant external-source facts. Note the graph's staleness warning. For each raw-source file, compare its last commit with the page's by commit order (`leo-librarian-docs-governance`): a raw source changed after the page is a candidate for a diff, and an undeterminable order is reported as "can't tell".
3. **Diff.** Find what is new, changed, contradicted or now stale. Distill and dedupe rather than copy: the wiki is high-signal, not a mirror.
4. **Write.** Apply the article edits and any index-file path update, in the `Wiki language` and in each translated copy.
5. **Report.** Give a short before and after summary per page (which sections changed) so the user can review or revert.
6. **Viewer.** After every write, rebuild `<Wiki directory>/index.html` with `scripts/leo-build-wiki-viewer.py --language "<Wiki language>"` (steps in `references/wiki-spa.md`): it embeds the pages so the file opens from disk, and sets the viewer's labels and `lang` tag to the wiki's language. A translated copy under `<Wiki directory>/<code>/` adds a language toggle (see `references/wiki-spa.md`). Tell the user to open that file. Never hand-edit the generated file.

## Guardrails
- Never invent facts; every claim traces to a raw or external source.
- The what-it-does section stays code-free; the where-the-code-lives section always carries the disclaimer.
- Bootstrap one page at a time; never mass-generate all pages in one run.
- Keep each index-file pointer to one line.