# Role assignment mechanics (leo-ctpo-assign-issue)

## Roles one layer below leo-ctpo

| Role | Agent file | Owns |
|---|---|---|
| leo-pm | plugins/leo-product/agents/leo-pm.md | idea → PRD → tracker; never production code |
| leo-design | plugins/leo-product/agents/leo-design.md | canvas specs, UI motion, prototypes, journeys, UX rules |
| leo-design-reviewer | plugins/leo-product/agents/leo-design-reviewer.md | leo-design critique and audit reports |
| leo-eng | plugins/leo-product/agents/leo-eng.md | backend and frontend implementation |
| leo-eng-reviewer | plugins/leo-product/agents/leo-eng-reviewer.md | convention audit and frontend load-speed review |
| leo-head-of-product | plugins/leo-product/agents/leo-head-of-product.md | impersonates any product role, one slice end to end |
| leo-product-maintain | plugins/leo-prodops/agents/leo-product-maintain.md | error-tracker triage, Dependabot, support ops |

The product roles (leo-pm, leo-design, leo-eng and their reviewers) are reached only through `leo-head-of-product`: leo-ctpo names the role, then dispatches the hub acting as it, and the hub loads that role's skills. Product roles never hand work to each other.

Outside this list: devops/infrastructure and releases → `leo-platform` (platform / release manager); QA sign-off before ship → `leo-qa`.

## Role → skills to load

Load every skill named in the role agent file's frontmatter `skills:` list, by exact name, with the Hermes `Skill` tool, before the role acts:

| Role | Skills to load |
|---|---|
| leo-pm | leo-product-pm-idea-to-prd, leo-product-pm-prd-to-tracker-work, leo-product-pm-create-tracker-issue |
| leo-design | leo-product-design-canvas-spec, leo-product-design-ui-motion-rules, leo-product-design-ui-prototype-design, leo-product-design-user-journey-flow-design, leo-product-design-ux-rules |
| leo-design-reviewer | leo-product-design-reviewer-critique-review |
| leo-eng | leo-product-eng-coder-spec-driven, leo-product-eng-coding-principles, plus the lane skill for the code area (backend, frontend, schemas, …) |
| leo-eng-reviewer | leo-product-eng-reviewer-convention-audit, leo-product-eng-reviewer-frontend-load-speed |
| leo-head-of-product | none declared (it impersonates; the impersonated role's skills load instead) |
| leo-product-maintain | none declared (it acts on reports from `leo-dev-ex` (codebase health) via its commands) |

## Steps

1. **Take the issue set.** Each issue or use-case owned by leo-ctpo goes in one list with its source.
2. **Size each issue.** Tier S/M/L per `leo-soft-skills-manager-playbook`; tier S gets a one-line plan and a direct edit.
3. **Decide the responsible role.** Exactly one role one layer below per issue; write `issue → role` plus a one-line why. Impersonate the role in the main session or spawn it as a subagent (plugins/leo-ctpo/agents/leo-ctpo.md § Role bots).
4. **Load skills.** Load the role's skills (table above) before any work starts.
5. **Brief the role.** Goal, exact files, acceptance criteria, what must not change; point to files and skills instead of pasting conventions or code.
6. **Check completion.** Files changed listed, checks run with results, report the outcome first, then what changed, what is verified and what is left. `leo-qa` sign-off gates any ship; `leo-platform` runs release and ship work.
