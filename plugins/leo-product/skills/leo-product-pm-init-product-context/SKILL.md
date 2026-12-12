---
name: leo-product-pm-init-product-context
description: Use when initializing or updating a project's PRODUCT.md context layer - audience and jobs, surfaces and modes, proof ledger, constraints, anti-goals, success signals - before design or copy work. Not for page review, copywriting, or a feature PRD.
---

# Init PRODUCT.md

PRODUCT.md is the context layer of the three-layer model: **context**
(PRODUCT.md: who, why, proof, constraints) → **visual identity**
(the `design-context` dependency writes DESIGN.md) → **surface discipline**
(web, slide, UI, copy). It is consumed by every discipline, not only product
design; this skill owns writing it, other plugins consume it through the
`product-context` dependency. For a web project the sequence is PRODUCT.md
first, DESIGN.md second: identity is declared knowing for whom and why.

## Common init protocol

The canonical protocol lives in `references/init-protocol.md`; the short form:

1. **Inspect before asking.** Read the project first - code, README, docs,
   existing copy, the live site when one is named - and infer everything
   inferable. Evidence beats interview.
2. **Ask only qualitative gaps** (audience intent, what success means, what
   this must never become) through ask-user, recommended option first.
3. **Never invent facts.** Missing proof becomes a marked placeholder
   `[DA COMPILARE: ...]` naming what only the owner can supply, or the claim
   is cut. No fabricated metrics, customers, quotes or capabilities.
4. **Update, never regenerate.** If PRODUCT.md exists, reconcile it against
   current evidence and keep its settled decisions; a rewrite that silently
   drops a decision is a defect.
5. **Validate, then hand off for independent review.** No claim without a
   source in the project, every placeholder listed in the report, and the
   output reviewed by a fresh context - never self-validated.

## What goes in

Template and section guidance: `references/product-md-template.md`.

- **What this is** - one paragraph: the thing, its primary job, and what kind
  of surface it is (identity card, tool, store, publication). Naming what it
  is *not* here prevents every downstream discipline from guessing.
- **Audience and jobs** - who arrives, from where, what they must understand,
  trust or complete, and the time budget they give it. Distinguish arrivals
  (first visit) from returning users; they have different jobs.
- **Surfaces and modes** - every surface or section declared with its mode:
  Persuade (decide and act), Read (understand), Experience (the work leads),
  Operate (complete tasks repeatedly). Hybrids declare per section. The mode
  table is what lets web, slide and UI work share one context without
  importing each other's criteria.
- **Proof ledger** - what may be claimed, each entry tied to real evidence in
  the project (a shipped thing, a linkable artefact, a measured number with
  its source). Not-yet-proof is declared as such, with the placeholder that
  would close it. Qualitative proof is legitimate; invented proof is not.
- **Constraints** - settled decisions downstream work must not reopen:
  positioning lines, banned framings, language, contact routes, technical or
  legal limits. A constraint cites where it was decided when that is known.
- **Anti-goals** - explicit: what this must never become, even if a template
  or a discipline's default would push it there. Anti-goals are what make
  refusals cheap later.
- **Success signals** - how anyone will know it works: measured where
  measurement exists, judged qualitatively where it does not - say which,
  and who judges, instead of inventing a metric.

## Boundaries

- **Context, not copy.** PRODUCT.md states who/why/proof; the words on the
  surface belong to copy work, the look to the `design-context` dependency.
  Do not draft headlines or pick colours here.
- **Context, not a PRD.** A feature's requirements, flows and acceptance
  criteria are PRD work; PRODUCT.md is the durable layer PRDs sit inside.
- **Register the file** where the project keeps its keys: if the repo
  vocabulary (`repo-vocabulary` dependency) defines a product-knowledge key,
  point it at PRODUCT.md; never invent a parallel registry.

## Handoff

This skill is a builder; its parallel reviewers already exist. The finished
PRODUCT.md goes to independent review through the `product-manager`
dependency (PM reviewer: audience, jobs, proof honesty) or the
`design-critique` dependency when the open questions are surface modes -
fresh context, builder never scores its own output. Report: sources read,
decisions inferred vs asked, placeholders left with their owner, and what
was not verified.
