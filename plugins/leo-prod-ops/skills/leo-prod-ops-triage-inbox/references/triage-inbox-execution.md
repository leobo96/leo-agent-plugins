# Triage inbox: execution

## Pulls
- **Error monitoring:** unresolved issues, prod first, then the other stages (filter by the environment tag), period 7d. Sort by users for prod and by frequency for non-prod. A title that starts with an emoji is an error-level log from our own code: read the message before ranking.
- **Support inbox:** open and recent conversations through the support-inbox adapter; the connector needs authorization.
- **CI:** `gh run list --branch <Base branch> --limit 20 --json databaseId,name,conclusion,status,headSha,url`; keep `failure` and `in_progress`, drop `skipped` (drafts, expected). Per failure: `gh run view <id> --json jobs --jq '.jobs[] | select(.conclusion=="failure") | {name, steps: [.steps[] | select(.conclusion=="failure") | .name]}'`, then `gh pr view <n> --json headRefOid,mergeStateStatus` for the PR whose head is that SHA (flag a promotion PR "(PROMOTION!)"). Also `gh pr checks` for the user's open ready PRs.

## Investigation
1. `git fetch origin <Base branch> <Release branch>`, then `git log origin/<Release branch>..origin/<Base branch>`: a fix may have merged since the run started, often from a sibling session.
2. Read the monitored issue itself for lifetime events, users, first seen, level, tags and extras; the 7d search understates a long-running issue. A missing user is unattributed, not zero impact.
3. `git log -S"<message or id>"` and the issue id in commit titles.
4. For a red spec: the failure block, the page snapshot and screenshot from the report artifact (download into its own new scratchpad directory), the same spec on the previous green run, the diff between the two heads.
5. List tracker issues by monitor id, message or spec name before proposing a new one.

## Issue tree
- The `tracker` dependency's adapter does the calls; issue text rules come from `leo-product-pm-create-tracker-issue` (TL;DR, `---`, collapsible agents block, Issue language, no local paths, no status in the description).
- Order: umbrella first (draft plan), one comment per item, then the sub-issues with the umbrella as parent, then one edit of the umbrella's agent block with the final plan and the children by key.
- A sub-issue has one outcome and one task; a group of items with the same root cause is one sub-issue listing every id.
- Statuses and comments carry progress; descriptions never do.
- Read-only everywhere else: no repo write, no worktree, no monitor or support-inbox write.
