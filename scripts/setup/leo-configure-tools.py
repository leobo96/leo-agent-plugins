#!/usr/bin/env python3
"""Configure the adapter CLIs from the repo's gitignored .env.

Reads <root>/.env (KEY=VALUE lines) and writes each token where its tool reads it:
  SLACK_TOKEN       -> ~/.config/slack/token        (leo-adapters-slack script)
  AIRTABLE_TOKEN    -> ~/.config/airtable/token     (leo-adapters-airtable script)
  SENTRY_AUTH_TOKEN -> ~/.sentryclirc [auth] token  (sentry-cli)
  INTERCOM_TOKEN    -> `fin auth login --with-token` (token on stdin)
  LD_ACCESS_TOKEN   -> ~/.config/ldcli/config.yml access-token (ldcli)
Never prints a token: the report carries key names and statuses only.

Usage: leo-configure-tools.py [--root DIR] [--dry-run]
"""
from __future__ import annotations

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

HOME = Path(os.environ.get("LEO_TOOLS_HOME") or os.environ.get("HOME", "~")).expanduser()  # LEO_TOOLS_HOME: tests only
KEYS = ["SLACK_TOKEN", "AIRTABLE_TOKEN", "SENTRY_AUTH_TOKEN", "INTERCOM_TOKEN", "LD_ACCESS_TOKEN"]


def read_env(path: Path) -> dict[str, str]:
    values: dict[str, str] = {}
    for line in path.read_text().splitlines():
        match = re.match(r"\s*(?:export\s+)?([A-Z][A-Z0-9_]*)=(.*)$", line)
        if match:
            values[match.group(1)] = match.group(2).strip().strip("'\"")
    return values


def write_private(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    fd = os.open(path, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    with os.fdopen(fd, "w") as handle:
        handle.write(text)
    os.chmod(path, 0o600)


def set_line(path: Path, pattern: str, line: str, header: str = "", dry_run: bool = False) -> bool:
    """Set one `key: value` line in a config file, keeping every other line. True when changed."""
    old = path.read_text() if path.is_file() else ""
    lines = old.splitlines()
    for i, existing in enumerate(lines):
        if re.match(pattern, existing):
            if re.sub(r"\s", "", existing) != re.sub(r"\s", "", line):
                lines[i] = line
            break
    else:
        if header and header not in lines:
            lines += [header]
            lines.append(line)
        elif header:
            lines.insert(lines.index(header) + 1, line)
        else:
            lines.append(line)
    new = "\n".join(lines) + "\n"
    if new == old:
        return False
    if not dry_run:
        write_private(path, new)
    return True


def fin_command() -> list[str] | None:
    if shutil.which("fin"):
        return ["fin"]
    if shutil.which("npx"):
        return ["npx", "--yes", "@intercom/cli"]
    return None


def configure(root: Path, dry_run: bool) -> dict[str, str]:
    env_file = root / ".env"
    if not env_file.is_file():
        return {".env": "missing: create it with the keys " + ", ".join(KEYS)}
    values = read_env(env_file)
    report: dict[str, str] = {}
    for key in KEYS:
        token = values.get(key, "")
        if not token:
            report[key] = "empty in .env, skipped"
            continue
        verb = "would write" if dry_run else "wrote"
        if key == "SLACK_TOKEN" or key == "AIRTABLE_TOKEN":
            target = HOME / ".config" / key.split("_")[0].lower() / "token"
            same = target.is_file() and target.read_text().strip() == token
            if not same and not dry_run:
                write_private(target, token)
            report[key] = "already set" if same else f"{verb} {target}"
        elif key == "SENTRY_AUTH_TOKEN":
            target = HOME / ".sentryclirc"
            changed = set_line(target, r"\s*token\s*=", f"token={token}", "[auth]", dry_run)
            report[key] = f"{verb} {target}" if changed else "already set"
        elif key == "LD_ACCESS_TOKEN":
            target = HOME / ".config" / "ldcli" / "config.yml"
            changed = set_line(target, r"access-token:", f"access-token: {token}", dry_run=dry_run)
            report[key] = f"{verb} {target}" if changed else "already set"
        elif key == "INTERCOM_TOKEN":
            command = fin_command()
            if not command:
                report[key] = "FAILED: neither fin nor npx is installed (npm install -g @intercom/cli)"
            elif dry_run:
                report[key] = "would run fin auth login --with-token"
            else:
                proc = subprocess.run([*command, "auth", "login", "--with-token"], input=token + "\n",
                                      capture_output=True, text=True, timeout=120)
                report[key] = "signed in with fin" if proc.returncode == 0 else "FAILED: fin auth login exited " + str(proc.returncode)
    return report


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--root", type=Path, default=Path(os.environ.get("CLAUDE_PROJECT_DIR") or os.getcwd()))
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    report = configure(args.root.resolve(), args.dry_run)
    print(json.dumps(report, indent=2))
    return 1 if any(v.startswith(("FAILED", "missing")) for v in report.values()) else 0


if __name__ == "__main__":
    sys.exit(main())
