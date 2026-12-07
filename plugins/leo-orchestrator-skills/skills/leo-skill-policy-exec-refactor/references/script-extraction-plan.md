# Script extraction plan

Plan which commands to extract into `scripts/*.py`. Not every command needs a script — only extract when the command is:

- **Complex**: multi-tool pipeline (gh + jq + git), conditional logic, error handling
- **Repeated**: same command pattern used by multiple skills
- **Structured output needed**: returns JSON/table that other skills parse
- **Stateful**: needs arguments, exit codes, structured results

## Step 1 — Inventory command patterns

For each skill being refactored, list every shell command in `SKILL.md`:

| Command | Frequency | Complexity | Output type | Candidate for script? |
|---|---|---|---|---|
| `gh pr list ... --json ... --jq ...` | 1 skill | High (jq filter) | JSON | Yes |
| `git rev-list --count ...` | 1 skill | Low | Number | No (keep in references) |
| `git show <sha>:<lockfile>` | Multiple skills | Low | Text | No |
| `gh run list --commit ... --json ...` | 2+ skills | Medium | JSON | Yes |
| `python3 ...` | Already a script | N/A | Structured | Already in scripts/ |

## Step 2 — Extract into scripts/*.py

For each candidate command:

1. **Identify inputs**: What arguments does it take? (pr number, slug, path, sha)
2. **Identify outputs**: What does it produce? (JSON, text, exit code)
3. **Identify side effects**: Does it write files? Call external APIs?
4. **Write the script**: Python with argparse, subcommands, structured output
5. **Update references/**: Replace inline command with `python3 scripts/<name>.py <args>`

## Step 3 — Script structure

Every extracted script follows this pattern:

```python
#!/usr/bin/env python3
"""One-line description."""

import subprocess
import sys
import json


def run(cmd, **kwargs):
    """Run a command, return (returncode, stdout, stderr)."""
    result = subprocess.run(cmd, capture_output=True, text=True, **kwargs)
    return result.returncode, result.stdout, result.stderr


def main():
    import argparse
    parser = argparse.ArgumentParser(description="<one-line description>")
    sub = parser.add_subparsers(dest="command")
    # ... subcommands ...
    args = parser.parse_args()
    # ... dispatch ...


if __name__ == "__main__":
    main()
```

## Step 4 — Update all references

After creating `scripts/<name>.py`:

1. Update `references/<skill>-execution.md`: replace inline command with `python3 scripts/<name>.py <args>`
2. Update any other skill that referenced the same command inline
3. Run `bash tests/run.sh` to verify nothing broke

## Examples of good extractions

| Before | After |
|---|---|
| `gh pr list --state open --json number,headRefName,baseRefName --jq '...'` | `python3 scripts/rebase-stacked-pr.py list-stacked --base main --base integration` |
| `git rev-list --count origin/<base>..HEAD` | `python3 scripts/rebase-stacked-pr.py ahead-behind <base> HEAD` |
| `gh run list --commit "$(gh pr view <n> --json headRefOid --jq .headRefOid)"` | `python3 scripts/wait-and-merge.py wait-and-check <n>` |

## When NOT to extract

- Single-use one-liner commands (keep in `references/`)
- Commands that are purely documentation examples
- Commands that are rules ("Never `git add -A`")
- Commands that require interactive user input mid-flow
