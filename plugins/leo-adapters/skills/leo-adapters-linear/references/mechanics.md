# Linear mechanics that bite

| Symptom | Fix |
|---|---|
| `#1` in an issue table became a link to an unrelated PR | write "Punto 1", never `#n` |
| A patch fails with "not found" around an issue ID | issue IDs are stored as `<issue …/>` tags: `linear issue view <ID>`, copy the stored text, anchor on plain text, or rewrite the whole description |
| A new milestone shows last | the CLI cannot reorder milestones: tell the user to drag it into place |
| The resource label still shows an old version | the CLI cannot rename resources: tell the user to rename it |
| An issue's status should be one the repo lists in `Human-only statuses` | human-only: say so, never change it (the owner of the rule is `Human-only statuses`) |
| An issue already has its own children | fold it into the milestone's macro (stage 1): children re-parented, content moved, marked duplicate |
| A patch on a table row with issue IDs garbles the table | rewrite the whole description instead of patching it |

## Assignee, cycle and parent on create
`linear issue create` takes `--assignee @me` (the signed-in developer), `--cycle active` (the team's current cycle; `next`, `previous`, a number or an offset also work) and `--parent <ISSUE>`. The same flags exist on `linear issue update`, so an issue created earlier is fixed with the update below. Always pass `--team <KEY>` with `--cycle`: without it the CLI resolves the cycle against its default team and fails with "Discrepancy between issue team and state, cycle or project". The update is `linear issue update <ID> --team <KEY> --assignee @me --cycle active --parent <UMBRELLA>`. A team with cycles switched off rejects `--cycle`: report that, do not retry. Check with `linear cycle list --team <KEY>`.
