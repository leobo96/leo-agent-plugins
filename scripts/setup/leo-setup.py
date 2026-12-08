#!/usr/bin/env python3
"""Leo Plugin Setup — interactive TUI.

Configures Orchestrator keys in CLAUDE.md and installs missing prerequisites
from templates. Replaces the orchestrator helper, the install-prerequisites
command, and the prereqs folder.

Usage:
    python3 app.py                          # interactive TUI
    python3 app.py --non-interactive        # print detected state as JSON

Run from (or with CLAUDE_PROJECT_DIR set to) the target repo.
"""
from __future__ import annotations

import json
import os
import re
import shutil
import subprocess
import sys
from pathlib import Path
from typing import Any

from textual.app import App, ComposeResult
from textual.containers import Horizontal, ScrollableContainer, Vertical
from textual.screen import Screen
from textual.widgets import (
    Button,
    Checkbox,
    Footer,
    Header,
    Input,
    Label,
    RadioButton,
    RadioSet,
    Static,
)

# ---------------------------------------------------------------------------
# Paths and discovery
# ---------------------------------------------------------------------------

PLUGIN = Path(
    os.environ.get("CLAUDE_PLUGIN_ROOT")
    or Path(__file__).resolve().parent
)
# Prerequisites (manifest + templates) live in scripts/setup/prereqs/,
# i.e. PLUGIN/prereqs/ when PLUGIN resolves to this scripts/setup folder.
ROOT = Path(os.environ.get("CLAUDE_PROJECT_DIR") or os.getcwd())
MANIFEST_PATH = PLUGIN / "prereqs" / "manifest.json"
TEMPLATES_DIR = PLUGIN / "prereqs" / "templates"


def find_repo_root() -> Path:
    """Git toplevel, else CLAUDE_PROJECT_DIR, else cwd."""
    try:
        out = subprocess.run(
            ["git", "rev-parse", "--show-toplevel"],
            capture_output=True, text=True, timeout=10,
        )
        if out.returncode == 0 and out.stdout.strip():
            return Path(out.stdout.strip())
    except (FileNotFoundError, subprocess.TimeoutExpired):
        pass
    return ROOT


def find_claude_md(root: Path) -> Path | None:
    """CLAUDE.md or .claude/CLAUDE.md, else None."""
    for name in ("CLAUDE.md", ".claude/CLAUDE.md"):
        p = root / name
        if p.is_file():
            return p
    return None


def load_json(path: Path, default: Any) -> Any:
    try:
        with open(path) as handle:
            return json.load(handle)
    except (OSError, ValueError):
        return default


# ---------------------------------------------------------------------------
# Orchestrator key parsing / writing
# ---------------------------------------------------------------------------

def _input_id(key: str) -> str:
    """Widget id for a key; Textual ids allow only letters, digits, underscores and hyphens."""
    return "input-" + re.sub(r"[^A-Za-z0-9_-]+", "-", key).strip("-").lower()


ORCHESTRATOR_KEYS = [
    "Base branch",
    "Integration branch",
    "Release branch",
    "Tracker",
    "Tracker key",
    "Human-only statuses",
    "Error monitoring",
    "Analytics",
    "Support inbox",
    "Deploy host",
    "Environments",
    "Package manager",
    "Typecheck command",
    "Related-test command",
    "Lint command",
    "Dead-code command",
    "Issue language",
    "Copy language",
]


def parse_orchestrator_keys(text: str) -> dict[str, str]:
    """Parse `- **Key:** value` lines from the ## Orchestrator section."""
    keys: dict[str, str] = {}
    in_section = False
    for line in text.splitlines():
        if line.startswith("## "):
            in_section = line.strip() == "## Orchestrator"
            continue
        if not in_section:
            continue
        m = re.match(r"^[-*]\s+\*\*(.+?)\*\*:\s*(.*)$", line)
        if m:
            name = m.group(1).strip()
            val = m.group(2).strip()
            # drop trailing (note)
            val = re.sub(r"\s*\([^)]*\)\s*$", "", val).strip()
            keys[name] = val
    return keys


def write_orchestrator_keys(claude_md: Path, keys: dict[str, str]) -> None:
    """Upsert Orchestrator keys into CLAUDE.md, creating the section if needed."""
    text = claude_md.read_text() if claude_md.exists() else ""
    lines = text.splitlines()

    # Build new Orchestrator block
    block: list[str] = ["## Orchestrator", ""]
    for key in ORCHESTRATOR_KEYS:
        val = keys.get(key, "")
        block.append(f"- **{key}:** {val}")

    # Find existing section
    start = None
    end = None
    in_section = False
    for i, line in enumerate(lines):
        if line.strip() == "## Orchestrator":
            start = i
            in_section = True
            continue
        if in_section and line.startswith("## "):
            end = i
            break
        if in_section:
            end = i + 1

    new_lines = lines[:start] if start is not None else lines
    new_lines.extend(block)
    if end is not None:
        new_lines.extend(lines[end:])
    elif start is None:
        # append at end
        pass

    claude_md.write_text("\n".join(new_lines) + "\n")


# ---------------------------------------------------------------------------
# Prerequisite detection (mirrors leo-prereqs.py)
# ---------------------------------------------------------------------------

SKIP_DIRS = ("node_modules", ".git", "dist", ".next", "build", ".turbo")


def list_files(patterns: list[str], root: Path) -> list[str]:
    if (root / ".git").is_dir():
        anywhere = []
        for pat in patterns:
            if "/" not in pat and not pat.startswith("*"):
                anywhere.extend([pat, f"*/{pat}"])
            else:
                anywhere.append(pat)
        out = subprocess.run(
            ["git", "ls-files", "--cached", "--others", "--exclude-standard", "--", *anywhere],
            cwd=root, capture_output=True, text=True, timeout=20,
        ).stdout
        return [line for line in out.splitlines() if line]
    found: list[str] = []
    for base, dirs, names in os.walk(root):
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
        for name in names:
            rel = os.path.relpath(os.path.join(base, name), root)
            if any(
                name == pat or rel == pat or name == pat.lstrip("*")
                for pat in patterns
            ):
                found.append(rel)
    return found


def grep_any(regex: str, files: list[str], root: Path, exclude: tuple[str, ...] = ()) -> bool:
    if (root / ".git").is_dir():
        cmd = ["git", "grep", "-lE", "-e", regex, "--", *files]
        for glob in exclude:
            cmd.extend([f":(exclude){glob}"])
        return subprocess.run(cmd, cwd=root, capture_output=True, text=True, timeout=20).returncode == 0
    cmd = ["grep", "-rlE"]
    for d in SKIP_DIRS:
        cmd.extend([f"--exclude-dir={d}"])
    for pat in files:
        cmd.extend([f"--include={pat}"])
    for g in exclude:
        cmd.extend([f"--exclude={g}"])
    cmd.extend(["-e", regex, "."])
    return bool(subprocess.run(cmd, cwd=root, capture_output=True, text=True).stdout.strip())


def file_mentions(files: list[str], regex: str, root: Path) -> bool:
    for rel in files:
        p = root / rel
        if not p.is_file():
            continue
        try:
            if re.search(regex, p.read_text()):
                return True
        except OSError:
            continue
    return False


def project_deps(root: Path) -> set[str]:
    deps: set[str] = set()
    for rel in list_files(["package.json"], root):
        data = load_json(root / rel, {})
        for key in ("dependencies", "devDependencies", "peerDependencies"):
            deps.update(data.get(key, {}))
    return deps


def applies(entry: dict[str, Any], deps: set[str], root: Path) -> bool:
    rule = entry.get("applies")
    if not rule:
        return True
    if "anyDep" in rule and not deps.intersection(rule["anyDep"]):
        return False
    if "anyFile" in rule and not list_files(rule["anyFile"], root):
        return False
    return True


def present(detect: dict[str, Any], root: Path) -> bool:
    if "allOf" in detect:
        return all(present(part, root) for part in detect["allOf"])
    if "grep" in detect:
        spec = detect["grep"]
        return grep_any(spec["re"], spec["files"], root, spec.get("exclude", ()))
    if "configMentions" in detect:
        spec = detect["configMentions"]
        return file_mentions(spec["files"], spec["re"], root)
    if "fileExists" in detect:
        return any((root / pat).is_file() for pat in detect["fileExists"])
    return True


def missing_prereqs(plugin_root: Path, root: Path) -> list[dict[str, Any]]:
    manifest = load_json(plugin_root / "prereqs" / "manifest.json", {"prereqs": []})
    overrides = load_json(root / ".claude" / "prereqs.json", {})
    deps = project_deps(root)
    result: list[dict[str, Any]] = []
    for entry in manifest["prereqs"]:
        if overrides.get(entry["id"], {}).get("ignore"):
            continue
        if not applies(entry, deps, root) or present(entry["detect"], root):
            continue
        path = overrides.get(entry["id"], {}).get("path", entry["path"])
        result.append({**entry, "path": path})
    return result


def install_prereq(plugin_root: Path, root: Path, prereq_id: str, dry_run: bool = False) -> int:
    manifest = load_json(plugin_root / "prereqs" / "manifest.json", {"prereqs": []})
    entry = next((item for item in manifest["prereqs"] if item["id"] == prereq_id), None)
    if entry is None:
        print(f"unknown prerequisite: {prereq_id}")
        return 0
    for required in entry.get("requires", []):
        install_prereq(plugin_root, root, required, dry_run)
    overrides = load_json(root / ".claude" / "prereqs.json", {})
    path = overrides.get(prereq_id, {}).get("path", entry["path"])
    if "<" in path or "+" in path:
        print(f"{prereq_id}: path '{path}' has a placeholder; set a real path in .claude/prereqs.json first")
        return 0
    dest_dir = path.rstrip("/") if not os.path.splitext(path)[1] else os.path.dirname(path)
    source_dir = plugin_root / entry["template"]
    created = 0
    if source_dir.is_dir():
        for base, _, names in os.walk(source_dir):
            for name in sorted(names):
                if name.endswith(".snippet.jsonc"):
                    continue
                relative = os.path.relpath(os.path.join(base, name), source_dir)
                dest = Path(dest_dir) / relative
                dest_full = root / dest
                if dest_full.exists():
                    print(f"SKIP (exists) {dest}")
                    continue
                print(f"{'WOULD CREATE' if dry_run else 'CREATE'} {dest}")
                if not dry_run:
                    dest_full.parent.mkdir(parents=True, exist_ok=True)
                    shutil.copyfile(source_dir / name, dest_full)
                created += 1
    print(f"{prereq_id}: {created} file(s) created.")
    return created


# ---------------------------------------------------------------------------
# Screens
# ---------------------------------------------------------------------------


class DetectScreen(Screen):
    """Screen 1: detect repo, CLAUDE.md, existing keys, package manager."""

    def compose(self) -> ComposeResult:
        yield Header(show_clock=True)
        yield Static("Leo Plugin Setup — Step 1: Detect", id="title")
        yield ScrollableContainer(
            Label("repo root", id="lbl-repo-root"),
            Label("CLAUDE.md: not found", id="lbl-claude-md"),
            Label("package manager: detecting…", id="lbl-pkg-mgr"),
            Label("existing Orchestrator keys: none", id="lbl-existing"),
            Button("Continue →", id="continue", variant="primary"),
            id="detect-container",
        )
        yield Footer()

    def on_mount(self) -> None:
        root = find_repo_root()
        self.query_one("#lbl-repo-root", Label).update(f"repo root: {root}")
        cm = find_claude_md(root)
        if cm:
            self.query_one("#lbl-claude-md", Label).update(f"CLAUDE.md: {cm}")
            keys = parse_orchestrator_keys(cm.read_text())
            self.query_one("#lbl-existing", Label).update(
                f"existing Orchestrator keys: {len(keys)} found"
            )
            self._claude_md = cm
            self._existing_keys = keys
        else:
            self.query_one("#lbl-claude-md", Label).update("CLAUDE.md: not found (will be created)")
            self._claude_md = None
            self._existing_keys = {}
        # package manager
        leo_pm = "unknown"
        for lock in ("pnpm-lock.yaml", "yarn.lock", "bun.lockb", "bun.lock", "package-lock.json"):
            if (root / lock).is_file():
                leo_pm = lock
                break
        self.query_one("#lbl-pkg-mgr", Label).update(f"package manager: {leo_pm}")
        self._root = root
        self._pkg_mgr = leo_pm

    def on_button_pressed(self, event: Button.Pressed) -> None:
        if event.button.id == "continue":
            self.app.push_screen(KeysScreen())


class KeysScreen(Screen):
    """Screen 2: edit Orchestrator keys."""

    def compose(self) -> ComposeResult:
        yield Header(show_clock=True)
        yield Static("Step 2: Orchestrator keys", id="title")
        yield ScrollableContainer(
            *[self._key_row(k) for k in ORCHESTRATOR_KEYS],
            Button("Continue →", id="continue", variant="primary"),
            Button("← Back", id="back", variant="default"),
            id="keys-container",
        )
        yield Footer()

    def _key_row(self, key: str) -> Horizontal:
        val = self.app.existing_keys.get(key, "")
        return Horizontal(
            Label(key, classes="key-label"),
            Input(value=val, id=_input_id(key)),
            classes="key-row",
        )

    def on_mount(self) -> None:
        self._root = self.app.root_path
        self._claude_md = self.app.claude_md
        self._existing_keys = dict(self.app.existing_keys)

    def on_button_pressed(self, event: Button.Pressed) -> None:
        if event.button.id == "continue":
            # collect values
            for key in ORCHESTRATOR_KEYS:
                inp = self.query_one(f"#{_input_id(key)}", Input)
                self._existing_keys[key] = inp.value
            self.app.existing_keys = self._existing_keys
            self.app.push_screen(PrereqsScreen())
        elif event.button.id == "back":
            self.app.pop_screen()


class PrereqsScreen(Screen):
    """Screen 3: select missing prerequisites to install."""

    def compose(self) -> ComposeResult:
        yield Header(show_clock=True)
        yield Static("Step 3: Prerequisites", id="title")
        yield ScrollableContainer(
            Label("Missing prerequisites (AUTO install without asking; ASK needs confirmation)", id="lbl-hint"),
            id="prereqs-container",
        )
        yield Horizontal(
            Button("Install selected →", id="install", variant="primary"),
            Button("Skip all", id="skip", variant="default"),
            Button("← Back", id="back", variant="default"),
            id="prereqs-buttons",
        )
        yield Footer()

    def on_mount(self) -> None:
        self._root = self.app.root_path
        self._plugin_root = self.app.plugin_root
        missing = missing_prereqs(self._plugin_root, self._root)
        self._missing = missing
        container = self.query_one("#prereqs-container", ScrollableContainer)
        if not missing:
            container.mount(Label("No missing prerequisites."))
            return
        for entry in missing:
            mode = entry.get("mode", "ASK")
            label = f"[{mode}] {entry['id']} — {entry['rule']}"
            default = mode == "AUTO"
            container.mount(Checkbox(label, id=f"cb-{entry['id']}", value=default))

    def on_button_pressed(self, event: Button.Pressed) -> None:
        if event.button.id == "install":
            selected = []
            for entry in self._missing:
                cb = self.query_one(f"#cb-{entry['id']}", Checkbox)
                if cb.value:
                    selected.append(entry["id"])
            self.app.selected_prereqs = selected
            self.app.push_screen(SummaryScreen())
        elif event.button.id == "skip":
            self.app.selected_prereqs = []
            self.app.push_screen(SummaryScreen())
        elif event.button.id == "back":
            self.app.pop_screen()


class SummaryScreen(Screen):
    """Screen 4: review and apply."""

    def compose(self) -> ComposeResult:
        yield Header(show_clock=True)
        yield Static("Step 4: Apply", id="title")
        yield ScrollableContainer(
            Label("changes will be written", id="lbl-summary"),
            Button("Apply", id="apply", variant="primary"),
            Button("← Back", id="back", variant="default"),
            id="summary-container",
        )
        yield Footer()

    def on_mount(self) -> None:
        lines: list[str] = []
        if self.app.existing_keys:
            lines.append("Orchestrator keys:")
            for key in ORCHESTRATOR_KEYS:
                val = self.app.existing_keys.get(key, "")
                if val:
                    lines.append(f"  - {key}: {val}")
        if self.app.selected_prereqs:
            lines.append("Prerequisites to install:")
            for pid in self.app.selected_prereqs:
                lines.append(f"  - {pid}")
        if not lines:
            lines.append("No changes.")
        self.query_one("#lbl-summary", Label).update("\n".join(lines))

    def on_button_pressed(self, event: Button.Pressed) -> None:
        if event.button.id == "apply":
            root = self.app.root_path
            cm = self.app.claude_md
            if cm is None:
                # create CLAUDE.md
                cm = root / "CLAUDE.md"
                cm.write_text("# Repo\n\n")
                self.app.claude_md = cm
            write_orchestrator_keys(cm, self.app.existing_keys)
            for pid in self.app.selected_prereqs:
                install_prereq(self.app.plugin_root, root, pid)
            self.app.exit(result="applied")
        elif event.button.id == "back":
            self.app.pop_screen()


# ---------------------------------------------------------------------------
# App
# ---------------------------------------------------------------------------


class LeoSetupApp(App):
    """Main TUI app."""

    root_path: Path
    plugin_root: Path
    claude_md: Path | None
    existing_keys: dict[str, str]
    selected_prereqs: list[str]

    CSS = """
    #title { text-align: center; text-style: bold; margin: 1; }
    #detect-container, #keys-container, #prereqs-container, #summary-container {
        padding: 1;
    }
    .key-row { height: 3; align: center middle; }
    .key-label { width: 30; }
    #prereqs-buttons, #summary-container Button { margin: 1; }
    """

    def __init__(self) -> None:
        super().__init__()
        self.root_path: Path = find_repo_root()
        self.plugin_root: Path = PLUGIN
        self.claude_md: Path | None = find_claude_md(self.root_path)
        self.existing_keys: dict[str, str] = parse_orchestrator_keys(
            self.claude_md.read_text()
        ) if self.claude_md and self.claude_md.is_file() else {}
        self.selected_prereqs: list[str] = []

    def on_mount(self) -> None:
        self.push_screen(DetectScreen())


def main() -> None:
    app = LeoSetupApp()
    result = app.run()
    if result == "applied":
        print("Setup complete.")
    else:
        print("Setup cancelled.")


if __name__ == "__main__":
    main()
