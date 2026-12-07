#!/usr/bin/env python3
"""Rebase stacked PR execution helpers.

Encapsulates shell commands from references/rebase-stacked-pr-execution.md:
- List open stacked PRs (gh pr list + jq filtering)
- Compute ahead/behind counts between branches (git rev-list)
- Verify remote branch existence (git ls-remote --heads)
- Check PR merge state (gh pr view --json)
- Find symbol consumers across a worktree (grep)
"""
import subprocess
import sys
import json
import os


def run(cmd, **kwargs):
    """Run a command, return (returncode, stdout, stderr)."""
    result = subprocess.run(cmd, capture_output=True, text=True, **kwargs)
    return result.returncode, result.stdout, result.stderr


def list_stacked_prs(base_branches):
    """List open PRs whose base is NOT a base/integration/release branch.

    Returns list of dicts: {number, headRefName, baseRefName}.
    These are the PRs stacked on feature branches (need rebasing).
    """
    base_filter = "|".join(base_branches)
    jq_filter = f'.[] | select(.baseRefName | test("^({base_filter})$") | not)'
    cmd = [
        "gh", "pr", "list", "--state", "open",
        "--json", "number,headRefName,baseRefName",
        "--jq", jq_filter,
    ]
    rc, stdout, stderr = run(cmd)
    if rc != 0:
        print(f"# ERROR: gh pr list failed: {stderr}", file=sys.stderr)
        return []
    try:
        return json.loads(stdout)
    except json.JSONDecodeError:
        return []


def ahead_behind_count(base_ref, target_ref):
    """Return (ahead, behind) commit counts from base_ref to target_ref."""
    rc, out, _ = run(["git", "rev-list", "--count", f"{base_ref}..{target_ref}"])
    ahead = int(out.strip()) if rc == 0 and out.strip().isdigit() else 0
    rc, out, _ = run(["git", "rev-list", "--count", f"{target_ref}..{base_ref}"])
    behind = int(out.strip()) if rc == 0 and out.strip().isdigit() else 0
    return ahead, behind


def remote_branch_exists(branch, remote="origin"):
    """Check if a branch exists on the remote."""
    rc, out, _ = run(["git", "ls-remote", "--heads", remote, branch])
    return bool(out.strip())


def pr_merge_state(pr_number):
    """Return PR state and mergeCommit SHA, or None if not found."""
    rc, out, _ = run(["gh", "pr", "view", str(pr_number),
                      "--json", "state,mergeCommit"])
    if rc != 0:
        return None
    try:
        return json.loads(out)
    except json.JSONDecodeError:
        return None


def find_symbol_consumers(worktree, symbol, exclude_module=None):
    """Find files in worktree that reference a symbol (excluding the module itself)."""
    cmd = ["grep", "-rn", symbol, f"{worktree}/apps", "--include=*.ts"]
    rc, out, _ = run(cmd)
    if rc != 0:
        return []
    consumers = []
    for line in out.stdout.splitlines():
        if exclude_module and exclude_module in line:
            continue
        consumers.append(line)
    return consumers


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Rebase stacked PR helpers")
    sub = parser.add_subparsers(dest="command")

    p_list = sub.add_parser("list-stacked", help="List open stacked PRs")
    p_list.add_argument("--base", action="append", required=True,
                         help="Base/integration/release branch name")

    p_rebase = sub.add_parser("rebase", help="Rebase upper branch onto new base")
    p_rebase.add_argument("worktree")
    p_rebase.add_argument("base_branch")
    p_rebase.add_argument("old_base_sha")
    p_rebase.add_argument("upper_branch")

    p_check = sub.add_parser("check-remote", help="Check if remote branch exists")
    p_check.add_argument("branch")

    p_state = sub.add_parser("pr-state", help="Get PR merge state")
    p_state.add_argument("pr_number", type=int)

    p_symbols = sub.add_parser("symbol-consumers", help="Find symbol consumers")
    p_symbols.add_argument("worktree")
    p_symbols.add_argument("symbol")
    p_symbols.add_argument("--exclude-module")

    p_verify = sub.add_parser("verify-present", help="Verify work present on remote")
    p_verify.add_argument("branch")
    p_verify.add_argument("path")

    args = parser.parse_args()

    if args.command == "list-stacked":
        prs = list_stacked_prs(args.base)
        for pr in prs:
            ahead, behind = ahead_behind_count(pr["baseRefName"], pr["headRefName"])
            print(f"PR #{pr['number']} {pr['headRefName']} <- {pr['baseRefName']} "
                  f"(ahead={ahead}, behind={behind})")
    elif args.command == "rebase":
        rc, _, err = run([
            "git", "-C", args.worktree, "rebase", "--onto",
            f"origin/{args.base_branch}", args.old_base_sha, args.upper_branch,
        ])
        sys.exit(rc)
    elif args.command == "check-remote":
        exists = remote_branch_exists(args.branch)
        print("EXISTS" if exists else "GONE")
    elif args.command == "pr-state":
        state = pr_merge_state(args.pr_number)
        if state:
            print(f"STATE={state['state']} MERGE_COMMIT={state.get('mergeCommit', 'none')}")
        else:
            print("STATE=unknown")
    elif args.command == "symbol-consumers":
        consumers = find_symbol_consumers(args.worktree, args.symbol, args.exclude_module)
        for c in consumers:
            print(c)
    elif args.command == "verify-present":
        rc, out, _ = run(["git", "ls-tree", "-r", "--name-only",
                          f"origin/{args.branch}", "--", args.path])
        present = bool(out.strip())
        print("PRESENT" if present else "MISSING")
    else:
        parser.print_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
