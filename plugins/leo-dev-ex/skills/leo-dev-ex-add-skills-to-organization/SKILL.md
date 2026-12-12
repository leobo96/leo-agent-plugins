---
name: leo-dev-ex-add-skills-to-organization
description: Use when new knowledge enters the organization — placing skills in their owning plugin and agents, folding a rule corpus into references, extracting from an external package, or adding one rule bullet to a skill (including PR review comments into rules).
argument-hint: <skill path | corpus folder | external package | the rule, in one sentence>
---

# Add skills to organization

The one knowledge-entry skill. Classify the input, run exactly one mode:
**place** a skill or set, **fold** a rule corpus, **extract** from an
external package, or **add one rule**. The mode is chosen by what the input
is, never by which command invoked this skill.

## Guard rails (every mode)

- **One home per skill and per piece of knowledge.** Never copy into two
  plugins; a second consumer references the owner by name or registry alias.
- **Generic first.** Product names and mechanics in `SKILL.md` are
  generalized (vocabulary technique, policy/exec refactor) before anything
  is placed, or flagged repo-specific and kept out of the plugins.
- **Ask, never guess.** An unresolved owner, a fold-vs-new-skill tie, or a
  placement conflict goes through ask-user, recommended option first.
- **Dry-run before applying.** Analysis is read-only; the plan or diff is
  shown and confirmed before edits to other skills. The single-rule mode is
  the one exception: its dry-run shown and clean is the confirmation.
- **Third-party knowledge is vendored, never left as-is.** Fold it into an
  existing skill's `references/` or make a new skill under the
  `leo-<plugin>-<role>-<topic>` convention; author and license travel with
  the content in `NOTICE.md`.
- **A user-invoked source is mined, not copied.** Extract only the knowledge
  a model can use on its own; drop the command, its interview/tooling steps
  and any detector scripts. No new user-invoked-only skills from vendoring.
- **Never commit or push.** Edit files only; report what changed, the checks
  run, and what is unverified.

## Mode 1 — Place a skill or set

A skill belongs to exactly one plugin (its home) and is preloaded or called
by zero or more role agents. This mode decides both and edits only after the
user confirms the plan.

1. **Load the input.** Read every `SKILL.md` named by the argument (a folder
   means every skill under it) with its `references/` and `scripts/`
   listing. No argument: list skills outside `plugins/*/skills/` or
   referenced by no agent, and ask which to place.
2. **Load the organization** per `references/organization-map.md`: plugins,
   their role, agents, and the skills each agent preloads.
3. **Check each skill is generic** before scoring, per
   `references/generic-check.md`. Classify generic, fixable or
   repo-specific; a repo-specific skill is not placed in a plugin.
4. **Score each skill** against `references/placement-criteria.md`: lane,
   audience (agent-only or user-invoked), consuming agent. A skill mixing
   design and engineering content is split by lane before placement.
5. **Classify** per skill: **clear** (one plugin leads on at least two
   criteria, none contradicts), **conflict** (tie or split lanes), **misfit**
   (no plugin fits: new plugin or split).
6. **Resolve conflicts** via ask-user, 2–4 options, evidence in one or two
   sentences, recommended first. A set never shares one answer by default.
7. **Show the plan** as a table — skill, generic status, home plugin,
   consuming agents, alias command (yes/no), why — and ask-user to confirm.
8. **Apply** the confirmed plan per `references/apply-placement.md`.
   Writing or slimming the skill itself: `references/lean-skill-writing.md`.
   Proving a change helps: `references/eval-preregistration.md`.

## Mode 2 — Fold a rule corpus

Fold a structured corpus of rules into each owning skill's `references/` as
generic, vocabulary-based rule docs, one `references/<id>.md` per rule, the
source file replaced by a one-line pointer. Policy and supported corpora:
`references/fold-corpus.md`; mechanics: `references/fold-corpus-execution.md`.
Dry-run the whole set, ask once, then apply exactly the shown set.

## Mode 3 — Extract from an external package

Mine an external skill or package for the knowledge worth keeping, decide
fold-vs-new-skill with the user when both fit, and place the result through
mode 1. Rules: `references/external-extraction.md` — read the real source,
reformulate principles, attribute in `NOTICE.md`, leave scripts, hooks and
catalogues behind, classify by discipline, pair every builder with its
parallel reviewer.

## Mode 4 — Add one rule

Add a single rule as one imperative bullet to the owning skill, or turn PR
review comments into rules and apply them. Policy: `references/add-rule.md`;
mechanics and script: `references/add-rule-execution.md` and
`scripts/leo-add-rule.py`; PR comments: `references/apply-pr-comments.md`.
