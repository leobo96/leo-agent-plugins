# Validating a DESIGN.md init

Run every check that applies and report the numbers; a check not run is
reported as not run. These are the checks the reference extraction passed:
YAML parse, reference resolution, verbatim-token diff, computed contrast.

## Checks

1. **Frontmatter parses.** Load the YAML with a real parser. Quoted colour
   functions (`"oklch(...)"`, `"color-mix(...)"`) are the usual failure;
   fix quoting, never the value.
2. **Every reference resolves.** Walk the frontmatter for `{path.to.token}`
   references and resolve each against the token tree. Count them and
   report the count; an unresolved reference is a defect, not a style
   choice. Primitives referencing primitives fail this check by rule.
3. **Tokens verbatim from code.** Diff every frontmatter value against the
   project's CSS/token source. A value present in DESIGN.md but absent
   from code means the file invented it: remove it or mark it
   `[DA COMPILARE: ...]`. Values in code but missing from DESIGN.md are
   either added, declared dormant, or listed in the report as omitted with
   the reason.
4. **Contrast computed numerically.** For every declared text/background
   pairing (body text, secondary text, accent-as-text, text on accent
   fill, both modes when both exist), compute the WCAG ratio from the
   actual colour values - convert oklch/color-mix to sRGB first - and
   state it next to the pairing. Declare only ratios that were computed;
   a pairing below AA for its text size is flagged in the file, not hidden
   by omission.
5. **Named rules against code.** Each named rule is checked against at
   least one place in the built project. A rule with no instance is
   aspiration: move it to a placeholder or cut it. Divergences found here
   are recorded with the code winning.
6. **Dormancy declared.** Tokens and components defined but rendered
   nowhere are listed as dormant in the body. If rendering cannot be
   verified (no build, no live surface), say so instead of guessing.

## Handoff

Validation output (parse result, reference count, verbatim diff result,
contrast table, divergences, dormant list) travels with the file to
independent review through the `visual-review` dependency. The reviewer
judges the extraction against the code; the builder's validation is
evidence, not a verdict.
