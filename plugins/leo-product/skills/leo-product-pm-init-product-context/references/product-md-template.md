# PRODUCT.md template

Shape proven on a real personal-site PRODUCT.md (identity card, not a
showcase): context first, proof as a ledger, anti-goals explicit, owner-only
gaps as marked placeholders. Adapt sections to the project; omit what is
genuinely irrelevant rather than filling it with boilerplate.

```markdown
# PRODUCT.md — <project name>

Context layer for this project: who it is for, what it must do, what counts
as proof, and what it must never become. Visual identity lives in
`DESIGN.md`; surface work (web, slide, UI, copy) consumes both.

## What this is

<One paragraph: the thing, its primary job, the kind of surface it is.
Name what it is not in the same breath. Canonical title/positioning line
verbatim, with banned framings named if any exist.>

## Audience

<Who arrives, from where, in what state; what they must understand, trust
or complete; the time budget (e.g. a 30-second first-screen test).
Returning users separately when their job differs.>

## Surfaces and their jobs

| Surface / section | Mode | Job |
|---|---|---|
| <home> | Experience | <the work itself leads> |
| <docs> | Read | <understand> |
| <pricing> | Persuade | <decide and act> |
| <settings> | Operate | <complete tasks> |

<Hybrids declare per section. Modes absent from this project are named as
absent ("no Persuade surface: nothing here asks for a decision") so no
discipline imports criteria for a mode that does not exist.>

## Proof ledger

<Each claim downstream work may make, tied to its evidence: shipped
artefact, linkable page, measured number with source and date. Then the
honest remainder:>

Not yet proof:
- <claim> — [DA COMPILARE: <evidence the owner must supply>]

## Constraints

<Settled decisions not to reopen: positioning, language, contact routes,
technical/legal limits, publication rules. Cite where each was decided
when known.>

## Anti-goals

<What this must never become, one bullet each, phrased so a future
template default can be refused by pointing here.>

## Success signals

<Measured where measurement exists (metric, source, cadence); judged
qualitatively where it does not (who judges, against what). If undecided:
[DA COMPILARE: analytics or qualitative judgement, and review cadence].>
```

## Filling rules

- **Evidence or placeholder, nothing between.** Every ledger entry and
  audience claim traces to the project or is marked `[DA COMPILARE: ...]`.
- **Modes are declared, not implied.** A surface without a mode will be
  judged by whichever discipline touches it first; the table prevents that.
- **Anti-goals are load-bearing.** Write at least the ones a generic
  template would violate (fake urgency, invented metrics, availability
  theatre, dashboard criteria on a reading page).
- **Keep it durable.** PRODUCT.md changes when context changes, not per
  feature; feature detail belongs in PRDs and specs that cite this file.
