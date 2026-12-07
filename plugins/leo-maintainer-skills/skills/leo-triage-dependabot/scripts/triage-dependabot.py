#!/usr/bin/env python3
"""Dependabot triage execution helpers.

Encapsulates shell commands from references/triage-dependabot-execution.md:
- List open Dependabot PRs (gh pr list --author app/dependabot)
- Get PR mergeable state (gh pr view --json mergeable)
- Get PR diff file list (gh pr diff --name-only)
- List CI runs by commit SHA (gh run list --commit)
- Get PR checks (gh pr checks)
- Get failed run logs (gh run view --log-failed)
"""
import subprocess
import sys
import json


def run(cmd, **kwargs):
    """Run a command, return (returncode, stdout, stderr)."""
    result = subprocess.run(cmd, capture_output=True, text=True, **kwargs)
    return result.returncode, result.stdout, result.stderr


def list_dependabot_prs(slug):
    """List open Dependabot PRs for a repo."""
    cmd = ["gh", "pr", "list", "-R", slug,
           "--author", "app/dependabot",
           "--state", "open",
           "--json", "number,title,baseRefName,headRefName,headRefOid,mergeable,createdAt"]
    rc, out, err = run(cmd)
    if rc != 0:
        print(f"# ERROR: gh pr list failed: {err}", file=sys.stderr)
        return []
    try:
        return json.loads(out)
    except json.JSONDecodeError:
        return []


def pr_mergeable(slug, pr_number):
    """Return mergeable state for a PR, or None."""
    rc, out, _ = run(["gh", "pr", "view", str(pr_number), "-R", slug,
                      "--json", "mergeable", "--jq", ".mergeable"])
    if rc != 0:
        return None
    return out.strip()


def pr_diff_files(slug, pr_number):
    """Return list of changed files in a PR diff."""
    rc, out, _ = run(["gh", "pr", "diff", str(pr_number), "-R", slug, "--name-only"])
    if rc != 0:
        return []
    return [l for l in out.stdout.splitlines() if l.strip()]


def list_runs_by_commit(slug, sha):
    """List CI runs for a given commit SHA."""
    cmd = ["gh", "run", "list", "-R", slug, "--commit", sha,
           "--json", "name,status,conclusion,event"]
    rc, out, _ = run(cmd)
    if rc != 0:
        return []
    try:
        return json.loads(out)
    except json.JSONDecodeError:
        return []


def pr_checks(slug, pr_number):
    """Return PR checks output."""
    rc, out, _ = run(["gh", "pr", "checks", str(pr_number), "-R", slug])
    return out.stdout if rc == 0 else ""


def run_view_logs(slug, run_id):
    """Return failed-run logs for a run ID."""
    rc, out, _ = run(["gh", "run", "view", str(run_id), "-R", slug, "--log-failed"])
    return out.stdout if rc == 0 else ""


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Dependabot triage helpers")
    sub = parser.add_subparsers(dest="command")

    p_list = sub.add_parser("list-prs", help="List open Dependabot PRs")
    p_list.add_argument("slug", help="repo slug (owner/name)")

    p_mergeable = sub.add_parser("mergeable", help="Get PR mergeable state")
    p_mergeable.add_argument("slug")
    p_mergeable.add_argument("pr_number", type=int)

    p_diff = sub.add_parser("diff-files", help="List PR diff files")
    p_diff.add_argument("slug")
    p_diff.add_argument("pr_number", type=int)

    p_runs = sub.add_parser("runs-by-commit", help="List CI runs by commit")
    p_runs.add_argument("slug")
    p_runs.add_argument("sha")

    p_checks = sub.add_parser("checks", help="Get PR checks")
    p_checks.add_argument("slug")
    p_checks.add_argument("pr_number", type=int)

    p_logs = sub.add_parser("run-logs", help="Get failed run logs")
    p_logs.add_argument("slug")
    p_logs.add_argument("run_id", type=int)

    args = parser.parse_args()

    if args.command == "list-prs":
        prs = list_dependabot_prs(args.slug)
        for pr in prs:
            print(f"PR #{pr['number']} {pr['title']} base={pr['baseRefName']} "
                  f"head={pr['headRefName']} mergeable={pr.get('mergeable', '?')}")
    elif args.command == "mergeable":
        state = pr_mergeable(args.slug, args.pr_number)
        print(state if state else "UNKNOWN")
    elif args.command == "diff-files":
        files = pr_diff_files(args.slug, args.pr_number)
        for f in files:
            print(f)
    elif args.command == "runs-by-commit":
        runs = list_runs_by_commit(args.slug, args.sha)
        for run_item in runs:
            print(f"{run_item.get('name','?')}: {run_item.get('status','?')}/{run_item.get('conclusion','?')}")
    elif args.command == "checks":
        print(pr_checks(args.slug, args.pr_number))
    elif args.command == "run-logs":
        print(run_view_logs(args.slug, args.run_id))
    else:
        parser.print_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
