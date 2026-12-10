#!/usr/bin/env python3
"""Wait-and-merge execution helpers.

Encapsulates shell commands from references/wait-and-merge.md:
- Wait for PR checks to reach terminal state (gh pr checks --watch)
- Re-fetch PR head SHA and list CI runs (gh pr view + gh run list)
- Merge PR with squash (gh pr merge)
- Verify merge landed (gh pr view --json)
"""
import subprocess
import sys
import json


def run(cmd, **kwargs):
    """Run a command, return (returncode, stdout, stderr)."""
    result = subprocess.run(cmd, capture_output=True, text=True, **kwargs)
    return result.returncode, result.stdout, result.stderr


def wait_for_checks(pr_number):
    """Block until every check reaches a terminal state."""
    rc, _, stderr = run(["gh", "pr", "checks", str(pr_number), "--watch"])
    return rc


def get_head_sha(pr_number):
    """Return the PR's current head SHA."""
    rc, out, _ = run(["gh", "pr", "view", str(pr_number),
                      "--json", "headRefOid", "--jq", ".headRefOid"])
    if rc != 0:
        return None
    return out.strip()


def list_runs_by_commit(sha):
    """List CI runs for a given commit SHA."""
    rc, out, _ = run(["gh", "run", "list", "--commit", sha, "--limit", "200",
                      "--json", "name,status,conclusion"])
    if rc != 0:
        return []
    try:
        return json.loads(out)
    except json.JSONDecodeError:
        return []


def pr_merge_state(pr_number):
    """Return PR state and merge commit SHA, or None."""
    rc, out, _ = run(["gh", "pr", "view", str(pr_number),
                      "--json", "state,mergedAt,mergeCommit"])
    if rc != 0:
        return None
    try:
        return json.loads(out)
    except json.JSONDecodeError:
        return None


def merge_pr(pr_number, expected_sha=None):
    """Squash-merge a PR and delete the branch. With expected_sha, gh refuses when the head moved."""
    cmd = ["gh", "pr", "merge", str(pr_number), "--squash", "--delete-branch"]
    if expected_sha:
        cmd += ["--match-head-commit", expected_sha]
    rc, out, err = run(cmd)
    return rc, out, err


# A run only counts as passed with one of these conclusions; anything else (pending, failure,
# action_required, startup_failure, stale, ...) blocks the merge.
PASSING = ("success", "skipped", "neutral")


def classify_runs(runs):
    """Return (failing_names, pending_names) for a list of gh run dicts."""
    failing, pending = [], []
    for item in runs:
        conclusion = item.get("conclusion")
        name = item.get("name", "unknown")
        if not conclusion or item.get("status") not in (None, "completed"):
            pending.append(name)
        elif conclusion not in PASSING:
            failing.append(name)
    return failing, pending


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Wait for checks and merge PR")
    sub = parser.add_subparsers(dest="command")

    p_wait = sub.add_parser("wait-and-check", help="Wait for checks, then inspect")
    p_wait.add_argument("pr_number", type=int)

    p_merge = sub.add_parser("merge", help="Squash-merge a PR")
    p_merge.add_argument("pr_number", type=int)
    p_merge.add_argument("--sha", help="head SHA that was checked (HEAD_SHA from wait-and-check); the merge is refused if the head moved")

    p_state = sub.add_parser("state", help="Check PR merge state")
    p_state.add_argument("pr_number", type=int)

    args = parser.parse_args()

    if args.command == "wait-and-check":
        rc = wait_for_checks(args.pr_number)
        if rc != 0:
            print(f"# ERROR: gh pr checks --watch failed (exit {rc})", file=sys.stderr)
            sys.exit(rc)

        sha = get_head_sha(args.pr_number)
        if not sha:
            print("# ERROR: could not determine head SHA", file=sys.stderr)
            sys.exit(1)

        print(f"HEAD_SHA={sha}")

        runs = list_runs_by_commit(sha)
        for run_item in runs:
            print(f"RUN {run_item.get('name', 'unknown')}: {run_item.get('conclusion') or 'pending'}")
        failing, pending = classify_runs(runs)
        if failing or pending:
            if failing:
                print(f"# FAILED: {', '.join(failing)}", file=sys.stderr)
            if pending:
                print(f"# NOT FINISHED: {', '.join(pending)}", file=sys.stderr)
            sys.exit(1)
        print("# ALL CHECKS PASSED")

    elif args.command == "merge":
        rc, out, err = merge_pr(args.pr_number, args.sha)
        print(out, end="")
        if err:
            print(err, end="", file=sys.stderr)
        sys.exit(rc)

    elif args.command == "state":
        state = pr_merge_state(args.pr_number)
        if state:
            commit = state.get("mergeCommit") or {}
            print(f"STATE={state['state']} MERGED_AT={state.get('mergedAt') or 'none'} "
                  f"MERGE_COMMIT={commit.get('oid') or 'none'}")
        else:
            print("STATE=unknown")
        sys.exit(0 if state else 1)

    else:
        parser.print_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
