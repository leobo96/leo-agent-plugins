# Step 8: document in the tracker

Every shipped PR ends up as a tracker issue inside a project. Runs only after a successful merge (a step-5 stop skips it). Use the repo's `Tracker` (through the `tracker` dependency, CLI first; tracker-specific mechanics are in the matching skill, for example the issue creation); resolve every team, status and project ID with the list commands, never guess one. Project naming, status and labels come from the repo's tracker conventions. A tracker failure never undoes the merge: `❌ tracker ... (<reason>)`.

### 8a. Is the PR part of multi-PR work?

Multi-PR when ANY holds:
- it is an umbrella sub-PR (base is an umbrella branch — see guard rails), or the umbrella itself;
- its title/body carries a series marker (`PR 2/4`, `part 2 of 4`, `(n/N)`) or links sibling PRs
  of the same series.

The **series name** is the umbrella PR's title, else the shared title prefix of the siblings.

**Multi-PR work: issue granularity follows the series' project.** Resolve the project first
(8c multi-PR rules: an existing series issue's project, else the series-name match, else the ask):
- Project is the repo's bug-backlog project → **one issue per PR**, each in that project. An umbrella gets
  no issue of its own; its ship only moves the sub-PRs' issues (8d).
- Any other project → **one issue for the whole series**. With an umbrella, 8b runs keyed on the
  umbrella PR (its branch/body/number), never the sub-PR. Without one, the series issue is the
  one linking any sibling PR. Each PR's ship finds or creates that issue and just attaches its
  own PR link. Never create a per-PR issue.

### 8b. Find or create the issue

Multi-PR work outside the repo's bug-backlog project: steps 1–2 check the umbrella PR and every sibling,
not just the shipped PR (8a).

1. Branch name (`headRefName`) or PR body contains an issue ID (`ABC-123`) → the `tracker` dependency's get-issue on that ID; that's it.
2. Else search: the `tracker` dependency's list-issues with a text search on the PR number and title keywords; an issue already linking this
   PR URL is it.
3. Else create it (ship's consent covers this, no ask) following
   the issue creation: in the repo's `Issue language`, TL;DR + two-part body (engineer part =
   `file → change → risk` table from the PR diff; agent part = root cause, fix,
   verification from the PR body), the repo's tracker team, assignee `me`, one Type label, PR in `links`.
   Never reference `Plans folder` paths — inline instead.
   If the PR follows up a feature that has its own tracker issue, file it as a sub-issue of that issue and inherit its project instead of asking which project.

Then attach the PR link(s) (shipped PR + back-port commit when step 7 produced one) if missing.

### 8c. Put it in a project

Skip when the issue already has a project.

- **Multi-PR** → the `tracker` dependency's list-projects, matching the series name. Found → set it on the issue (no ask: the
  series already decided it). Not found → `ask-user` proposing a new project: name per
  conventions, the repo's tracker team, status `In Progress` (work has started), lead `me`, description =
  outcome + list of the series' PRs. Options: create it (Recommended) / pick an existing one /
  leave unattached. Create only on an explicit yes, then set it on the issue.
- **Single PR** → the `tracker` dependency's list-projects (active statuses: Backlog, Planned, In Progress) and rank by fit
  against the PR title, touched paths and the issue's area. `ask-user` with the top ≤3
  candidates (best first, one-line why each) plus the `Housekeeping project` (the catch-all for CI, tooling and
  housekeeping PRs; suggest it instead of "leave unattached", and rank it first for such PRs). Never create a project
  for a single PR, and never attach to a guess without the answer.

### 8d. Status

- Base `<base>`, PR naming one issue → move the issue to the `Status after base merge` value (the `tracker` dependency's list-statuses confirms it
  exists for the team, then save-issue sets the status). Status missing → `❌ tracker <ID> not moved (no
  `Status after base merge` state)`; never invent a different status.
- Umbrella sub-PR → leave the status alone; the umbrella's ship moves it.
- Series PR without an umbrella, outside the repo's bug-backlog project → move the shared issue only when this
  PR's marker is the last one (`n/N` with n = N). Otherwise, or with no marker, leave it alone:
  `⏸ tracker <ID> not moved (series PR n/N, not the last)`.
- Shipping the umbrella itself → move the umbrella's issue; under the repo's bug-backlog project, move every
  issue in that project that links one of the umbrella's merged sub-PRs instead.
- Base `<integ>` → leave the status alone.
- **PR naming two or more issues** (this wins over the umbrella and series bullets above, which then only decide which issues are listed) → ask once (ask-user, multi-select, one option per key, none recommended)
  which of them this PR finishes. Move only those to `Status after base merge`; every other key keeps its
  status and gets a one-line tracker comment saying the PR was partial
  (`⏸ tracker <ID> kept in <status> (partial PR #<n>)`). The keys of such a PR sit in the body as
  `Part of <KEY>-123` and never in the branch name or title: a key there makes the tracker's GitHub link move
  the issue (In Progress on open, `Status after base merge` on merge) whether or not the PR finishes it.
- **Partial step of an issue** (the issue stays open after this PR, e.g. tags added now, wiring
  later) → same rule: key out of the branch name and title, `Part of <KEY>-123` in the body, PR attached
  through `links` with the title `#<n> <what>`. The non-closing wording links without moving the issue, so
  there is nothing to reset afterwards; if the issue moved anyway, get-issue and set it back to its earlier
  status. Only the PR that finishes the issue carries its key in the branch or title.

