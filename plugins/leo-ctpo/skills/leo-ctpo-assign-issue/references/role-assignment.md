# Role assignment mechanics (leo-ctpo-assign-issue)

## Roles one layer below leo-ctpo

Resolve every role to its agent definition in the registry; this file names no implementation.

| Role | Owns |
|---|---|
| QA | independent verification and the blocking sign-off (the `quality-gate` dependency, spawned or a fresh session, never the producer or repairer) |
| Security | security sweep and sign-off gate for a security-relevant change |
| Platform manager | devops, infrastructure, release, ship, promotion |
| Product maintainer | error-tracker triage, Dependabot, support ops |
| DevEx | agent capabilities, rules, codebase health |

The product roles (PM, designer, design reviewer, coder, engineering reviewer) are reached directly by leo-ctpo, one at a time, through their dependencies — impersonated by default, spawned only with a stated motivation. Product roles never hand work to each other; they report back.

## Role → lane to load

Impersonating a role loads only the lane skill its agent file routes the intent to, plus its always-on skills; spawning preloads its `skills:` list (the `role-playing` dependency). The lanes live in the role's own agent definition, not here.

## Steps

1. **Take the issue set.** Each issue or use-case owned by leo-ctpo goes in one list with its source.
2. **Size each issue.** Tier S/M/L per the management playbook skill; tier S gets a one-line plan and a direct edit.
3. **Decide the responsible role.** Exactly one role one layer below per issue; write `issue → role` plus a one-line why. Impersonate the role in the main session by default; spawn it only with one of the four motivations stated (the `role-playing` dependency).
4. **Load the lane.** Load the role's lane (above) before any work starts.
5. **Brief the role.** Goal, exact files, acceptance criteria, what must not change; point to files and skills instead of pasting conventions or code.
6. **Check completion.** Files changed listed, checks run with results, report the outcome first, then what changed, what is verified and what is left. The QA sign-off gates any ship; the `platform-operator` dependency runs release and ship work.
