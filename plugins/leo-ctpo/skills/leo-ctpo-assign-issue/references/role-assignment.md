# Role assignment mechanics (leo-ctpo-assign-issue)

## Roles one layer below leo-ctpo

Resolve every role to its agent definition in the composition root skill (`leo-composition-root`); this file names no implementation.

| Role | Owns |
|---|---|
| Product hub | impersonates any product role, one slice end to end |
| QA | independent verification and the `leo-qa` module (sign-off) gate |
| Security | security sweep and sign-off gate for a security-relevant change |
| Platform manager | devops, infrastructure, release, ship, promotion |
| Product maintainer | error-tracker triage, Dependabot, support ops |
| DevEx | agent capabilities, rules, codebase health |

The product roles (PM, designer, design reviewer, coder, engineering reviewer) are reached only through the `leo-product` module (leo-head-of-product): leo-ctpo names the role, then dispatches the hub acting as it, and the hub loads that role's skills. Product roles never hand work to each other.

## Role → skills to load

Load every skill named in the role agent definition's frontmatter or `skills:` list, by exact name, before the role acts. The list lives in the role's own agent definition, not here: a role with no list declares none (the `leo-product` module (leo-head-of-product) impersonates, so the impersonated role's skills load instead).

## Steps

1. **Take the issue set.** Each issue or use-case owned by leo-ctpo goes in one list with its source.
2. **Size each issue.** Tier S/M/L per the management playbook skill; tier S gets a one-line plan and a direct edit.
3. **Decide the responsible role.** Exactly one role one layer below per issue; write `issue → role` plus a one-line why. Impersonate the role in the main session or spawn it as a subagent (the Role bots section of the tech-lead agent and the `leo-soft-skills` module (impersonate-role)).
4. **Load skills.** Load the role's skills (table above) before any work starts.
5. **Brief the role.** Goal, exact files, acceptance criteria, what must not change; point to files and skills instead of pasting conventions or code.
6. **Check completion.** Files changed listed, checks run with results, report the outcome first, then what changed, what is verified and what is left. The QA sign-off gates any ship; the `leo-platform` module runs release and ship work.
