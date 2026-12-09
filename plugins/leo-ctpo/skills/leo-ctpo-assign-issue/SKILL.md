---
name: leo-ctpo-assign-issue
description: Use when a set of issues or use-cases is owned by leo-ctpo: size each one, decide which role one layer below is responsible, load that role's skills before it acts, and verify each task is completed before reporting.
---

# leo-ctpo-assign-issue: assign owned issues to the role below and load its skills

When leo-ctpo owns a set of issues (use-cases), this skill guarantees three things:

1. **Task is completed.** No issue is reported done unless its files are changed, its checks ran with results, and the outcome was reported — outcome first, then what changed, specs and run results, what is left unverified.
2. **Responsible role is decided.** For every issue, leo-ctpo names exactly one direct report and writes down why: the `leo-product` module (leo-head-of-product) (which then acts as the `leo-product` module (leo-pm), designer, design reviewer, coder or engineering reviewer), QA, Security, the `leo-platform` module, the `leo-prodops` module (leo-product-maintain) or DevEx. Devops/infrastructure and releases go to the `leo-platform` module; QA sign-off before ship goes to QA. Roles resolve in `leo-composition-root`.
3. **Skills are loaded.** Before the chosen role acts, every skill listed in that role agent file's `skills:` block is loaded by exact name (Hermes `Skill` tool). The role works only with those loaded skills.

Read `references/role-assignment.md` for the step-by-step, the role → skills mapping, and the completion check. Never run a moved step from memory.
