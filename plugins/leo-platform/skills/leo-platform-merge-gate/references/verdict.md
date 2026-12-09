# Verdict

Run the checks in order. A hit in section 1 or 2 decides the verdict. Report every hit.

## Inputs to read
- `gh pr view <n> --json number,title,author,state,isDraft,baseRefName,headRefName,headRefOid,mergeable,mergeStateStatus,reviewDecision,labels,files`
- The repo's vocabulary keys listed in `SKILL.md`, and the domain map the `Domains` key names (owners mapped to GitHub logins, path globs per domain).
- The developer's own saved preferences for merging their own PRs.
- The developer's GitHub login: `gh api user --jq .login`.

## 1. STOP (the developer fixes, nobody reviews yet)
- `state` is not `OPEN`: already merged or closed. Go to cleanup if the branch still exists.
- `headRefName` is the Base, Integration or Release branch: a long-lived head is never squashed.
- `mergeable` is `CONFLICTING`: name the conflict. Do not resolve it here.
- `mergeStateStatus` is not `CLEAN` (BLOCKED, BEHIND, UNSTABLE, DIRTY, HAS_HOOKS count as not clean until explained): name the status. BEHIND by more than about 10 commits means rebase first (`merge-steps.md`).
- Checks are pending or failing on the current head SHA. Pending means wait (`CI wait policy`), failing means fix the failure. A check that failed on the base too is reported as known and still needs the developer's word.
- No completed green run of the PR workflow on the head: `gh run list --branch <headRefName> --workflow "<name>" --json headSha,status,conclusion` must show `headSha` equal to `headRefOid`, `status` completed, `conclusion` success. "No red check" is not green. Typical causes: the PR marked ready while a push landed (the run on the old commit cancelled, the one on the new commit skipped as a draft), or the base merged into the branch (no run started on the merge commit). Fix: `gh pr ready <n> --undo`, then `gh pr ready <n>`, then wait. Applies to every size of change.
- A `HOLD` label: the deploy gate must be confirmed met, then the developer removes the label.
- Merge preconditions no hook checks: a dirty PR worktree, a bound secret not confirmed set on the target stages, other open PRs touching the same files.
- The PR is a draft. When `CI skips drafts` is yes it has no check results: `STOP: draft -> mark ready to run CI`, with the developer's agreement.
- Evidence missing from the PR body: screenshots a UI diff owes (per `UI PR screenshot policy`) or a body that says "pending" or "on request"; a sent-to-inbox check for an email diff; the `Journey walk:` line of the `verification` module (journey-walk) for a journey feature, or a walk with a broken row or an unwalked row on a payment, sign-up or redeem path. An umbrella PR owes the evidence of all its sub-PRs.
- A diff that changes a response shape or adds a route with no release-order line in the body, or a line saying the web needs a backend not yet deployed on the target.
- No tracker issue key in the PR title or branch when `Tracker` is set: ask which issue it belongs to.
- A title, body or branch that names a parent or series key plus child keys. Name only the issue this PR closes.

## 2. HUMAN-REVIEW (a person must look)
- Base is the `Release branch`. Always. Name the release owner (the owner of the release domain in the `Domains` map, else "ask the team") and say the promotion PR stays a draft.
- The diff touches a domain whose owner is not the developer. Ask that owner. A finished PR with no prior alignment is also reported as a process miss.
- The developer's preference does not cover the merge: the PR is not theirs, the base is not one they allow, or no preference is saved. Ask a reviewer from the owning domain, or the lead.
- `reviewDecision` is `CHANGES_REQUESTED`, or a review thread is open.
- A user-visible diff where the review or the UI check is not done, or a UI choice not covered by a recorded decision.
- The Tests section lists a money, auth or redirect path as "not verified", "not run" or "to try by hand": ask the product owner whether it ships unverified, and name the path.
- A walk with `confused` rows and no issue or vote linked, or a sentence flagged as false for a persona in approved copy.
- The PR widens who can reach a surface and the specs and walk cover only the old audience.
- The diff touches a critical-journey spec: never quarantined or deleted without the product owner's agreement.
- The diff reaches production data, a secret, a migration or an infra change the plan did not authorise.

## 3. AUTO-MERGE
Only when sections 1 and 2 are clean. State each fact in the output:
- The author is the developer and their preference allows merging their own PRs into this base once checks pass on the head and the state is CLEAN.
- Checks are green on the SHA read now: name the run id and its `headSha`.
- No domain owner is missing: every touched domain is the developer's own, or the owner already approved.
- A sub-PR into an umbrella branch squashes on the local gates; full CI runs once, on the umbrella PR.

## Hard limits
Never override the hooks, the lint rules, the prod-data rules, anything that reaches the release branch, or the domain owners. Never set a `Human-only statuses` value.
