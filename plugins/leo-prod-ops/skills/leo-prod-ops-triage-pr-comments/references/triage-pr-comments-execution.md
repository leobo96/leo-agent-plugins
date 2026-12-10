# Triage PR comments: execution

- PRs: `gh pr list --author @me --state all --limit 40 --json number,title,state,mergedAt,url`.
- Per PR, human comments only (skip bots): `gh api repos/{owner}/{repo}/pulls/<n>/comments`, `.../issues/<n>/comments`, `.../pulls/<n>/reviews`.
- Tracker: list the comments of each issue key found in the PRs, through the tracker adapter. Tracker review links cannot be commented through the tracker tools: reply on the GitHub PR.
- Tracker reply: comment on the issue with the parent comment id for a thread, and mention the person with a notifying mention.
