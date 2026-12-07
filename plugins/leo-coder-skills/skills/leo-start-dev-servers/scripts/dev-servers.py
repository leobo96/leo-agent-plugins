#!/usr/bin/env python3
"""Dev servers execution helpers.

Encapsulates shell commands from references/dev-servers-execution.md:
- Discover primary checkout and current worktree paths
- Check a busy port's PID cwd to determine same/other worktree
- Copy env files without overwriting
"""
import subprocess
import sys
import os
import shutil


def find_worktrees():
    """Return (primary_checkout, current_worktree) absolute paths.

    Parses `git worktree list --porcelain` output. The first worktree
    entry is the primary checkout; the entry matching $PWD is the
    current worktree.
    """
    result = subprocess.run(
        ["git", "worktree", "list", "--porcelain"],
        capture_output=True, text=True, check=True,
    )
    worktrees = []
    for line in result.stdout.splitlines():
        if line.startswith("worktree "):
            worktrees.append(line.split(" ", 1)[1])

    current = os.path.abspath(os.getcwd())
    primary = worktrees[0] if worktrees else current

    # Find the worktree entry that matches the current directory
    current_wt = current
    for wt in worktrees:
        if os.path.abspath(wt) == current:
            current_wt = wt
            break

    return primary, current_wt


def check_port_cwd(pid):
    """Return the cwd of a process, or None if not found."""
    result = subprocess.run(
        ["lsof", "-p", str(pid)], capture_output=True, text=True
    )
    for line in result.stdout.splitlines():
        if "cwd" in line:
            parts = line.split()
            if len(parts) >= 4:
                return parts[-1]
    return None


def copy_env_file(src_path, dest_dir):
    """Copy a file without overwriting (cp -n equivalent)."""
    dest = os.path.join(dest_dir, os.path.basename(src_path))
    if os.path.exists(dest):
        return dest, False  # already exists, not copied
    shutil.copy2(src_path, dest)
    return dest, True


def main():
    import argparse
    parser = argparse.ArgumentParser(description="Dev server helpers")
    parser.add_argument("--worktrees", action="store_true",
                        help="Print PRIMARY=<path> and CURRENT=<path>")
    parser.add_argument("--port-cwd", type=int, metavar="PID",
                        help="Print CWD=<path> for a busy port's PID")
    parser.add_argument("--copy-env", nargs=2, metavar=("SRC", "DEST_DIR"),
                        help="Copy SRC env file into DEST_DIR without overwriting")
    args = parser.parse_args()

    if args.worktrees:
        primary, current = find_worktrees()
        print(f"PRIMARY={primary}")
        print(f"CURRENT={current}")
    elif args.port_cwd:
        cwd = check_port_cwd(args.port_cwd)
        print(f"CWD={cwd or 'unknown'}")
    elif args.copy_env:
        src, dest_dir = args.copy_env
        dest, copied = copy_env_file(src, dest_dir)
        if copied:
            print(f"COPIED={dest}")
        else:
            print(f"EXISTS={dest}")
    else:
        parser.print_help()
        sys.exit(1)


if __name__ == "__main__":
    main()
