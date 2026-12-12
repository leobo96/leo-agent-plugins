# Extract knowledge from an external package

How external skills and packages enter this organization. The extraction is
a knowledge transfer, not an install: what lands here is rewritten in this
repo's words, owned by exactly one skill, and reviewed like anything else.

## Read the real source

- Judge a package from its own `SKILL.md`, references and scripts — never
  from rankings, install counts or articles about it. Popularity is not
  extractable knowledge: a single instruction file, a searchable database
  and a command system are different kinds of thing, and the audit says
  which one this is before anything is taken.
- Verify the license from the source itself before extracting. No license
  in the wrapper means extract from the licensed upstream, or not at all.

## Reformulate, never copy

- Take principles, mechanisms and decision rules; rewrite them in this
  repo's voice and vocabulary. No copied text, no copied catalogues.
- Attribution travels with the content: upstream author, license and what
  was taken go in the receiving skill's `NOTICE.md`.
- Knowledge written in-house to fill a gap the package does not cover is
  declared as such in the reference and the NOTICE — never passed off as
  extracted.

## Leave the machinery behind

Scripts, hooks, detector engines, installers, theme/style catalogues and
asset kits stay upstream. They are dependencies and taste imposed by
someone else; the knowledge is what survives without them. A user-invoked
source is mined for model-usable knowledge only (see SKILL.md guard rails).

## Classify by discipline

- Name the discipline the knowledge belongs to and the surface it judges.
  A package that confuses disciplines — web criteria applied to app UI,
  dashboard criteria applied to a landing — is flagged as defective in that
  respect, not praised as versatile; extract only the part that knows
  which surface it is for, with modes declared per surface.
- Hierarchy by evidence: a stronger-evidence review or rule replaces a
  weaker one, it is never averaged with it. Still < rendered < exercised
  behaviour; a claim with a source beats a claim with a ranking.

## Pair every builder with its reviewer

- Every new agent is created together with its parallel reviewer, in the
  same phase, never as a later add-on. The same holds for builder/reviewer
  skill pairs in library plugins: extracted builder knowledge lands only
  with the reviewer that judges its output in a fresh context.
- Extracted knowledge that produces output declares its independent review
  handoff; nothing scores its own work.

## Decide the home

Fold into an existing skill's `references/` when the knowledge serves that
skill's lane; make a new skill when it is a discipline of its own. When both
fit, the user chooses. Then place it through mode 1 of this skill, with
eval trigger cases for what should and should not fire it.
