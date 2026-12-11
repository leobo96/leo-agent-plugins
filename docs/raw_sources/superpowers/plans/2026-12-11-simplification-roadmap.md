# Simplification roadmap (retroactive record)

Goal: review the leo-agent-plugins corpus (ignoring `docs/`) against "does it need to exist", then remove or condense what does not, with no behavior change. No tracker is configured for this repo (no `Tracker` key in `CLAUDE.md`), so there is no umbrella issue; this file and the CHANGELOG are the record.

Constraints: base branch `main`; related tests `bash tests/run.sh`; no typecheck; draft PRs, squash merge; explicit-path staging; every rule ID, severity, hard value and cross-reference that a SKILL.md or test depends on survives a condense.

## Phases (all merged, in order)

| PR | Phase | What |
|---|---|---|
| #182 | Structural removals | 34 vendored library-doc references (skills point to Context7); 13 `*-dependencies` skills (the registry names each capability's target); `leo-head-of-product` and the `product-hub` alias; routing references 11 to 5; `scripts/move_skills.sh`, `create_manifests.py`, `scripts/setup/demo` |
| #183 | Second pass | one `tests/skill-structure-check.sh` replaces 109 identical eval scripts; 11 per-guard `.md`; setup inventory docs; module generators and the scaffold-backend-module skill; `leo-shared-superpowers-stand-ins`; `leo-dev-ex-skill-policy-exec-refactor`; `leo-eng-reviewer` loads convention skills on demand; many reference condenses (mobile-native, sweep-method, animation guide, typography, unslop, standards, variant-picker, evals) |
| #185 | Sweep lanes | accessibility and performance lanes |
| #186 | Scoring | critique-review `scoring-canvas`, `scoring-static`, `scoring-built-ui` merged into `scoring-modes.md`; security-rules trimmed |
| #187, #188 | Eval fixtures | identical `skips/prompt.md` files shared by symlink; the cross-plugin links of #188 were reverted (see exceptions), the two inside leo-prod-ops stay |
| #189 | Sweep and QA | remaining sweep lanes, baseline, QA corpus-mode, layer-placement and import-time references |
| #190 | QA rubric | one copy of the rubric and classes in `references/corpus/rubric-and-classes.md` |

Result: about 410k words on `main` before to about 320k after (excluding `docs/`); `bash tests/run.sh` 786 passed, 0 failed; `claude plugin eval` trigger cases pass 3/3 on the changed skills.

## Decided exceptions

- **QA corpus folder stays near 7.5k words**, not 3k: what is left is procedure, schema and paste-in briefs that subagents rely on; duplicated and narrative text is already cut. Decided with the user.
- **`NOTICE.md` files stay real files** (a licence notice travels with its skill).
- **No cross-plugin symlinks.** A link into another plugin or a repo-level folder dangles when one plugin is copied on its own, and `claude plugin eval` then cannot load the case; tested in an isolated copy. Symlinks stay only inside one plugin, where they resolve in isolation.
- **Known unrelated failure:** the typescript-rules `quality` eval case scores 0.00 before and after this work (the skill is not loaded for a code-only prompt).
