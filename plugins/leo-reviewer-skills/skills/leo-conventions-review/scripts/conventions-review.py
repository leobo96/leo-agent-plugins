#!/usr/bin/env python3
"""Conventions review execution helpers.

Encapsulates shell commands from references/conventions-execution.md:
- Get diff scope against a base branch
- Extract added lines (+ lines) with file:line info from a git diff
"""
import subprocess
import sys
import re


def run(cmd, **kwargs):
    """Run a command, return (returncode, stdout, stderr)."""
    result = subprocess.run(cmd, capture_output=True, text=True, **kwargs)
    return result.returncode, result.stdout, result.stderr


def get_diff_scope(base_branch):
    """Get the diff between base branch and HEAD."""
    rc, out, err = run(["git", "diff", f"origin/{base_branch}...HEAD"])
    return rc, out, err


def get_uncommitted_diff():
    """Get uncommitted changes."""
    rc, out, err = run(["git", "diff"])
    if rc != 0 or not out.strip():
        rc, out, err = run(["git", "diff", "--cached"])
    return rc, out, err


def extract_added_lines(diff_text):
    """Extract added lines from a git diff, returning (file, line_number, content).

    A '+' line that is not '+++' is an addition. We track the current file
    from 'diff --git' and '+++ b/' lines, and the line number from '@@' hunks.
    """
    results = []
    current_file = None
    new_start = None

    for line in diff_text.splitlines():
        if line.startswith("diff --git "):
            # Extract destination file from "diff --git a/old b/new"
            parts = line.split(" ")
            for i, p in enumerate(parts):
                if p.startswith("b/") and i + 1 == len(parts):
                    current_file = p[2:]
                    break
                if p == "b/" and i + 1 < len(parts):
                    current_file = parts[i + 1]
                    break
        elif line.startswith("+++ b/"):
            current_file = line[6:]
        elif line.startswith("@@ "):
            # Parse "@@ -old_start,old_count +new_start,new_count @@"
            match = re.search(r"\+(\d+)", line)
            if match:
                new_start = int(match.group(1))
        elif line.startswith("+") and not line.startswith("+++"):
            if current_file and new_start is not None:
                results.append((current_file, new_start, line[1:]))
                new_start += 1

    return results


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Conventions review helpers")
    sub = parser.add_subparsers(dest="command")

    p_diff = sub.add_parser("diff-scope", help="Get diff against base branch")
    p_diff.add_argument("base_branch")

    p_uncommitted = sub.add_parser("uncommitted", help="Get uncommitted changes")

    p_extract = sub.add_parser("extract-added", help="Extract added lines from diff")
    p_extract.add_argument("base_branch")

    args = parser.parse_args()

    if args.command == "diff-scope":
        rc, out, err = get_diff_scope(args.base_branch)
        if rc != 0:
            print(err, file=sys.stderr)
            sys.exit(rc)
        print(out, end="")
    elif args.command == "uncommitted":
        rc, out, err = get_uncommitted_diff()
        if rc != 0:
            print(err, file=sys.stderr)
            sys.exit(rc)
        if not out.strip():
            print("(no uncommitted changes)")
        else:
            print(out, end="")
    elif args.command == "extract-added":
        rc, out, err = get_diff_scope(args.base_branch)
        if rc != 0:
            print(err, file=sys.stderr)
            sys.exit(rc)
        if not out.strip():
            rc, out, err = get_uncommitted_diff()
            if rc != 0 or not out.strip():
                print("(empty diff — no violations possible)")
                return
        added = extract_added_lines(out)
        for file_path, line_no, content in added:
            print(f"{file_path}:{line_no}:{content}")
    else:
        parser.print_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
