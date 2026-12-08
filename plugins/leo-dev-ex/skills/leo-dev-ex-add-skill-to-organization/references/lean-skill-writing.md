# Writing and slimming a skill, lean

Distilled from gstack (MIT) `write-skill`; a rewrite, not a copy. Use when writing a new skill, adding a lesson to one, or slimming a bloated one.

## Put each fact on the lowest level that still reaches the agent before it needs it
| Level | Holds | Loaded |
|---|---|---|
| description | one trigger per case | every session |
| SKILL.md | what every task needs | every use |
| `references/` | what some tasks need, behind a line saying when to read it | that case |
| the tool's `--help` | flags, values, examples | when the agent picks the command |
| tool replies, errors, tests | the right name, the fix, the next step | when a guess is wrong |

## Edit ladder (stop at the first step that handles the change)
1. **Fix it below the skill:** a clearer error, a flag, a check or a test in the tool. Prose is for judgment calls.
2. **Earn its place:** add a step, instruction, check or default only with evidence it helps, or a dated plan to measure it. If a fresh session does it right without the line, add nothing.
3. **Edit, don't append:** change the line that already covers the idea; each meaning lives in one place.
4. **Pick its level** from the table.
5. **Rule, not story:** one positive rule under a short name; the incident goes in the commit message.

Keep two or three safety lines inline for each risky area: writes, data leaving the machine, paid spend. When code changes a name or flag a skill teaches, update the skill in the same change.

## Check and record
- Record the size before and after in the commit message (`Skill-Size: <before>→<after> bytes`). A skill that grew over 10% since its last diet gets a diet, not another addition.
- Say what evidence backs the change: a run, a results file, or `safety: <reason>`.
- Rerun the case that prompted the change in a fresh session.
