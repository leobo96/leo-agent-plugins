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
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable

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
    or Path(__file__).resolve().parents[2] / "plugins" / "leo-guardians"
)
# Prerequisites (manifest + templates) live in scripts/setup/prereqs/.
ROOT = Path(os.environ.get("CLAUDE_PROJECT_DIR") or os.getcwd())
PREREQS_DIR = Path(__file__).resolve().parent / "prereqs"
MANIFEST_PATH = PREREQS_DIR / "manifest.json"
TEMPLATES_DIR = PREREQS_DIR / "templates"


MARKETPLACE = "leo-agent-plugins"


def marketplace_plugins() -> list[str]:
    manifest = load_json(PLUGIN.parents[1] / ".claude-plugin" / "marketplace.json", {"plugins": []})
    return [entry["name"] for entry in manifest.get("plugins", [])]


def claude_bin() -> str:
    return os.environ.get("LEO_CLAUDE_BIN") or "claude"


def installed_plugins() -> set[str]:
    import subprocess

    try:
        out = subprocess.run([claude_bin(), "plugin", "list", "--json"], capture_output=True, text=True, timeout=60).stdout
        return {item["id"].split("@")[0] for item in json.loads(out) if item.get("id", "").endswith(f"@{MARKETPLACE}")}
    except (OSError, ValueError, KeyError, subprocess.SubprocessError):
        return set()


def local_enabled_plugins(root: Path) -> dict[str, Any]:
    wanted = [f"{name}@{MARKETPLACE}" for name in marketplace_plugins()]
    have = (load_json(root / ".claude" / "settings.local.json", {}).get("enabledPlugins") or {})
    return {"wanted": wanted, "notEnabled": [key for key in wanted if have.get(key) is not True]}


def enable_plugins_locally(root: Path, dry_run: bool) -> list[str]:
    path = root / ".claude" / "settings.local.json"
    settings = load_json(path, {})
    enabled = settings.setdefault("enabledPlugins", {})
    todo = local_enabled_plugins(root)["notEnabled"]
    if todo and not dry_run:
        for key in todo:
            enabled[key] = True
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(json.dumps(settings, indent=2) + "\n")
    return [f"{'would enable' if dry_run else 'enabled'} {key} in .claude/settings.local.json" for key in todo]


HOOK_TEMPLATE = PLUGIN / "hooks" / "hooks.settings.json"
GUARD_COMMAND = re.compile(r'([\w.-]+\.(?:sh|py))"?((?: [a-z][\w-]*)*)\s*$')


def guard_ids(commands: Iterable[str]) -> set[str]:
    """Name each guard by its script and arguments ("leo-prereqs.py gate"), so a registration matches whatever checkout path it resolved to."""
    ids = set()
    for command in commands:
        match = GUARD_COMMAND.search(command or "")
        if match:
            ids.add(match.group(1) + match.group(2))
    return ids


def registered_guard_ids(path: Path) -> set[str]:
    try:
        settings = json.loads(path.read_text()) if path.is_file() else {}
    except (OSError, ValueError):
        return set()
    groups = [group for event in (settings.get("hooks") or {}).values() if isinstance(event, list) for group in event if isinstance(group, dict)]
    return guard_ids(hook.get("command", "") for group in groups for hook in group.get("hooks", []) if isinstance(hook, dict))


def guardians_hook_status(root: Path) -> dict[str, Any]:
    """Since the guard hooks are registered through settings (leo-install-settings.py --hooks), "wired" means every
    guard in hooks.settings.json is registered at user or repo level, and a duplicate is a guard registered in two files."""
    import subprocess

    state = "missing"
    try:
        out = subprocess.run([claude_bin(), "plugin", "list", "--json"], capture_output=True, text=True, timeout=60).stdout
        for item in json.loads(out):
            if item.get("id") == f"leo-guardians@{MARKETPLACE}":
                state = "enabled" if item.get("enabled") else "disabled"
    except (OSError, ValueError, subprocess.SubprocessError):
        state = "unknown"
    wanted = registered_guard_ids(HOOK_TEMPLATE)
    places = {
        "~/.claude/settings.json": Path.home() / ".claude" / "settings.json",
        ".claude/settings.json": root / ".claude" / "settings.json",
        ".claude/settings.local.json": root / ".claude" / "settings.local.json",
    }
    seen: set[Path] = set()
    found = {}
    for label, path in places.items():  # run from the home folder, the repo's settings.json is the user one: count it once
        if path.resolve() not in seen:
            seen.add(path.resolve())
            found[label] = registered_guard_ids(path) & wanted
    registered = set().union(*found.values())
    duplicates = [label for label, ids in found.items() if any(ids & other for name, other in found.items() if name != label)]
    missing = sorted(wanted - registered)
    return {
        "leoGuardians": state,
        "registeredIn": [label for label, ids in found.items() if ids],
        "missingHooks": missing,
        "duplicateHookEntries": duplicates,
        "wired": bool(wanted) and not missing and not duplicates,
    }


def missing_plugins() -> list[str]:
    have = installed_plugins()
    return [name for name in marketplace_plugins() if name not in have]


def install_plugins(names: list[str], dry_run: bool) -> list[str]:
    import subprocess

    log: list[str] = []
    for name in names:
        if dry_run:
            log.append(f"would install {name}@{MARKETPLACE}")
            continue
        proc = subprocess.run([claude_bin(), "plugin", "install", f"{name}@{MARKETPLACE}"], capture_output=True, text=True, timeout=300)
        log.append(f"{'installed' if proc.returncode == 0 else 'FAILED'} {name}@{MARKETPLACE}" + ("" if proc.returncode == 0 else f": {(proc.stderr or proc.stdout).strip()[:120]}"))
    return log


def install_global_settings(dry_run: bool) -> list[str]:
    import subprocess

    command = [sys.executable, str(Path(__file__).resolve().parent / "leo-install-settings.py"), "--hooks", *(["--dry-run"] if dry_run else [])]
    proc = subprocess.run(command, capture_output=True, text=True, timeout=60)
    lines = (proc.stdout + proc.stderr).strip().splitlines()
    return lines if proc.returncode == 0 else [f"FAILED: {line}" for line in lines]


def configure_tools(root: Path, dry_run: bool) -> list[str]:
    import subprocess

    command = [sys.executable, str(Path(__file__).resolve().parent / "leo-configure-tools.py"), "--root", str(root), *(["--dry-run"] if dry_run else [])]
    proc = subprocess.run(command, capture_output=True, text=True, timeout=300)
    lines = (proc.stdout + proc.stderr).strip().splitlines()
    return lines if proc.returncode == 0 else [f"FAILED: {line}" for line in lines]


def detect_package_manager(root: Path) -> str:
    for lock in ("pnpm-lock.yaml", "yarn.lock", "bun.lockb", "bun.lock", "package-lock.json"):
        if (root / lock).is_file():
            return lock
    return "unknown"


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


def find_instructions_file(root: Path) -> Path | None:
    """The first of AGENTS.md, CLAUDE.md, .claude/CLAUDE.md that holds Orchestrator keys (as the hooks read them),
    else the first that exists, else None. A stub AGENTS.md beside a real CLAUDE.md must not hide its keys."""
    found = [root / name for name in ("AGENTS.md", "CLAUDE.md", ".claude/CLAUDE.md") if (root / name).is_file()]
    for p in found:
        if parse_orchestrator_keys(p.read_text()):
            return p
    return found[0] if found else None


find_claude_md = find_instructions_file


def load_json(path: Path, default: Any) -> Any:
    try:
        with open(path) as handle:
            return json.load(handle)
    except (OSError, ValueError):
        return default


def undefined_keys(vocab: list[VocabKey], values: dict[str, str]) -> list[str]:
    """Setup requires every vocabulary key to hold a value; `n/a - reason` counts when a concept truly does not apply."""
    return [key.name for key in vocab if not values.get(key.name, "").strip()]


# ---------------------------------------------------------------------------
# Orchestrator key parsing / writing
# ---------------------------------------------------------------------------

def _input_id(key: str) -> str:
    """Widget id for a key; Textual ids allow only letters, digits, underscores and hyphens."""
    return "input-" + re.sub(r"[^A-Za-z0-9_-]+", "-", key).strip("-").lower()


FALLBACK_KEYS = [
    "Base branch", "Integration branch", "Release branch", "Tracker", "Tracker key",
    "Human-only statuses", "Error monitoring", "Analytics", "Support inbox", "Deploy host",
    "Environments", "Package manager", "Typecheck command", "Related-test command",
    "Lint command", "Dead-code command", "Issue language", "Copy language",
]

CONCEPTS_RELATIVE = Path("skills") / "leo-registry-repo-concepts" / "references" / "concepts.md"


@dataclass(frozen=True)
class VocabKey:
    name: str
    concept: str = ""
    example: str = ""


def find_concepts_file() -> Path | None:
    """The concept table: checkout layout first, then the installed plugin cache."""
    here = Path(__file__).resolve()
    candidates = list((here.parents[2] / "plugins").glob(f"*/{CONCEPTS_RELATIVE}")) if len(here.parents) > 2 else []
    if candidates:
        return candidates[0]
    cache = Path.home() / ".claude" / "plugins"
    if cache.is_dir():
        for found in cache.rglob("concepts.md"):
            if found.parent.parent.name == "leo-registry-repo-concepts":
                return found
    return None


def parse_concept_table(text: str) -> list[VocabKey]:
    """Rows of `| Concept | `Key`, `Key 2` | `example`, `example 2` |`."""
    found: list[VocabKey] = []
    for line in text.splitlines():
        if line.startswith("## Optional"):
            break
        cells = [c.strip() for c in line.strip().strip("|").split("|")]
        if len(cells) < 3 or not line.lstrip().startswith("|"):
            continue
        names = re.findall(r"`([^`]+)`", cells[1])
        if not names or cells[0] in ("Concept", "---") or set(cells[0]) <= {"-"}:
            continue
        examples = re.findall(r"`([^`]+)`", cells[2])
        for index, name in enumerate(names):
            example = examples[index] if len(examples) == len(names) else ""
            found.append(VocabKey(name=name, concept=cells[0], example=example))
    return found


def discover_vocabulary(existing: dict[str, str]) -> list[VocabKey]:
    """Keys the plugin's skills read (the concept table), then keys the repo already defines."""
    concepts_file = find_concepts_file()
    table = parse_concept_table(concepts_file.read_text()) if concepts_file else []
    keys = table or [VocabKey(name=name) for name in FALLBACK_KEYS]
    known = {key.name for key in keys}
    keys.extend(VocabKey(name=name, concept="defined in this repo") for name in existing if name not in known)
    return keys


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
        m = re.match(r"^[-*]\s+\*\*(.+?):?\*\*:?\s*(.*)$", line)
        if m:
            name = m.group(1).strip()
            val = m.group(2).strip()
            # drop trailing (note)
            val = re.sub(r"\s*\([^)]*\)\s*$", "", val).strip()
            keys[name] = val
    return keys


def upsert_orchestrator(text: str, keys: dict[str, str], original: dict[str, str]) -> str:
    """Set changed or new non-empty keys in the ## Orchestrator section; every other line stays as written."""
    lines = text.splitlines()
    start = next((i for i, line in enumerate(lines) if line.strip() == "## Orchestrator"), None)
    if start is None:
        end = len(lines)
        lines = lines + ([""] if lines and lines[-1].strip() else []) + ["## Orchestrator", ""]
        start = len(lines) - 2
        end = len(lines)
    else:
        end = next((i for i in range(start + 1, len(lines)) if lines[i].startswith("## ")), len(lines))
    pending: list[str] = []
    for key, value in keys.items():
        value = value.strip()
        if not value or value == original.get(key):
            continue
        entry = f"- **{key}:** {value}"
        pattern = re.compile(r"^[-*]\s+\*\*" + re.escape(key) + r":?\*\*:?")
        for i in range(start + 1, end):
            if pattern.match(lines[i]):
                lines[i] = entry
                break
        else:
            pending.append(entry)
    if pending:
        bullets = [i for i in range(start + 1, end) if re.match(r"^[-*]\s+\*\*", lines[i])]
        insert_at = bullets[-1] + 1 if bullets else start + 1
        lines[insert_at:insert_at] = pending
    return "\n".join(lines) + "\n"


REPO_VALUES_FILE = Path(".claude") / "repo-values.json"


def load_repo_values(root: Path) -> dict[str, str]:
    """The cold keys: a flat {key: value} map the repo owns, not loaded into every session."""
    data = load_json(root / REPO_VALUES_FILE, {})
    return {str(k): str(v) for k, v in data.items()} if isinstance(data, dict) else {}


def load_all_values(root: Path) -> tuple[dict[str, str], dict[str, str]]:
    """(CLAUDE.md keys, repo-values keys). CLAUDE.md wins when both define a key."""
    claude_md = find_claude_md(root)
    in_md = parse_orchestrator_keys(claude_md.read_text()) if claude_md and claude_md.is_file() else {}
    return in_md, load_repo_values(root)


def write_values(root: Path, claude_md: Path, keys: dict[str, str], original: dict[str, str],
                 in_md: dict[str, str], dry_run: bool = False) -> dict[str, list[str]]:
    """Changed keys go where they already live; new keys go to the repo-values file."""
    changed = {k: v.strip() for k, v in keys.items() if v.strip() and v.strip() != original.get(k)}
    to_md = {k: v for k, v in changed.items() if k in in_md}
    to_file = {k: v for k, v in changed.items() if k not in in_md}
    if not dry_run:
        if to_md:
            text = claude_md.read_text() if claude_md.exists() else ""
            claude_md.write_text(upsert_orchestrator(text, {**in_md, **to_md}, in_md))
        if to_file:
            values = load_repo_values(root)
            values.update(to_file)
            target = root / REPO_VALUES_FILE
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(json.dumps(values, indent=2, ensure_ascii=False) + "\n")
    return {"claudeMd": sorted(to_md), "repoValues": sorted(to_file)}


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
    expanded: list[str] = []
    for rel in files:
        expanded += [rel] if (root / rel).is_file() else list_files([rel], root)
    for rel in expanded:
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


def repo_defines_key(key: str, root: Path) -> bool:
    claude_md = find_claude_md(root)
    return bool(claude_md and claude_md.is_file() and parse_orchestrator_keys(claude_md.read_text()).get(key))


def present(detect: dict[str, Any], root: Path) -> bool:
    if "allOf" in detect:
        return all(present(part, root) for part in detect["allOf"])
    if "anyOf" in detect:
        return any(present(part, root) for part in detect["anyOf"])
    if "orchestratorKey" in detect:
        return repo_defines_key(detect["orchestratorKey"], root)
    if "grep" in detect:
        spec = detect["grep"]
        return grep_any(spec["re"], spec["files"], root, spec.get("exclude", ()))
    if "configMentions" in detect:
        spec = detect["configMentions"]
        return file_mentions(spec["files"], spec["re"], root)
    if "fileExists" in detect:
        return bool(list_files(detect["fileExists"], root))
    return True


def missing_prereqs(plugin_root: Path, root: Path) -> list[dict[str, Any]]:
    manifest = load_json(PREREQS_DIR / "manifest.json", {"prereqs": []})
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
    manifest = load_json(PREREQS_DIR / "manifest.json", {"prereqs": []})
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
    source_dir = PREREQS_DIR / entry["template"]
    if not source_dir.is_dir():
        print(f"{prereq_id}: template folder not found: {source_dir}")
        return 0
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
                    shutil.copyfile(source_dir / relative, dest_full)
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
            in_md, in_file = load_all_values(root)
            keys = {**in_file, **in_md}
            self.query_one("#lbl-existing", Label).update(
                f"existing keys: {len(in_md)} in CLAUDE.md, {len(in_file)} in {REPO_VALUES_FILE}"
            )
            self._claude_md = cm
            self._existing_keys = keys
        else:
            self.query_one("#lbl-claude-md", Label).update("CLAUDE.md: not found (will be created)")
            self._claude_md = None
            self._existing_keys = {}
        # package manager
        leo_pm = detect_package_manager(root)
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
        yield Static("Step 2: Vocabulary keys", id="title")
        yield Horizontal(
            Button("Continue →", id="continue", variant="primary"),
            Button("← Back", id="back", variant="default"),
            Label("", id="lbl-keys-progress"),
            id="keys-buttons",
        )
        yield ScrollableContainer(*[self._key_row(k) for k in self.app.vocab], id="keys-container")
        yield Footer()

    def _update_progress(self) -> None:
        filled = sum(1 for key in self.app.vocab if self.query_one(f"#{_input_id(key.name)}", Input).value.strip())
        self.query_one("#lbl-keys-progress", Label).update(f"{filled} of {len(self.app.vocab)} keys have a value")

    def on_input_changed(self, event: Input.Changed) -> None:
        self._update_progress()

    def _key_row(self, key: VocabKey) -> Horizontal:
        val = self.app.existing_keys.get(key.name, "")
        field = Input(value=val, placeholder=key.example, id=_input_id(key.name))
        field.tooltip = key.concept or None
        return Horizontal(Label(key.name, classes="key-label"), field, classes="key-row")

    def on_mount(self) -> None:
        self._root = self.app.root_path
        self._claude_md = self.app.claude_md
        self._existing_keys = dict(self.app.existing_keys)
        self._update_progress()

    def on_button_pressed(self, event: Button.Pressed) -> None:
        if event.button.id == "continue":
            # collect values
            for key in self.app.vocab:
                inp = self.query_one(f"#{_input_id(key.name)}", Input)
                self._existing_keys[key.name] = inp.value
            missing = undefined_keys(self.app.vocab, self._existing_keys)
            if missing:
                self.query_one(f"#{_input_id(missing[0])}", Input).focus()
                self.app.notify(
                    f"{len(missing)} key(s) still empty, first: {missing[0]}. Every key needs a value (use 'n/a - reason' if it does not apply).",
                    severity="error", timeout=8,
                )
                return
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
            for key in self.app.vocab:
                val = self.app.existing_keys.get(key.name, "")
                if val and val != self.app.original_keys.get(key.name):
                    lines.append(f"  - {key.name}: {val}")
        if self.app.selected_prereqs:
            lines.append("Prerequisites to install:")
            for pid in self.app.selected_prereqs:
                lines.append(f"  - {pid}")
        self.missing_plugins = missing_plugins()
        if self.missing_plugins:
            lines.append("Plugins to install:")
            lines.extend(f"  - {name}@{MARKETPLACE}" for name in self.missing_plugins)
        not_enabled = local_enabled_plugins(self.app.root_path)["notEnabled"]
        if not_enabled:
            lines.append("Plugins to enable in .claude/settings.local.json:")
            lines.extend(f"  - {key}" for key in not_enabled)
        fmap = feature_map_status(self.app.root_path, self.app.existing_keys)
        lines.append(f"Feature map: {fmap['state']} ({fmap['path']})" + ("; ask an agent to build it with leo-shared-feature-map" if fmap["state"] == "missing" else ""))
        hooks = guardians_hook_status(self.app.root_path)
        lines.append(f"Hooks: {'wired' if hooks['wired'] else 'not wired'} (leo-guardians {hooks['leoGuardians']})"
                     + (f"; {len(hooks['missingHooks'])} guard hook(s) not registered, run apply --global-settings" if hooks["missingHooks"] else "")
                     + (f"; the same guard is registered in {', '.join(hooks['duplicateHookEntries'])}" if hooks["duplicateHookEntries"] else ""))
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
            write_values(root, cm, self.app.existing_keys, self.app.original_keys, self.app.in_md)
            for pid in self.app.selected_prereqs:
                install_prereq(self.app.plugin_root, root, pid)
            install_plugins(self.missing_plugins, dry_run=False)
            enable_plugins_locally(root, dry_run=False)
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
    #keys-buttons { height: 3; padding: 0 1; }
    #keys-buttons Button { margin-right: 2; }
    #lbl-keys-progress { margin-top: 1; }
    .key-row { height: 3; align: center middle; }
    .key-label { width: 30; }
    #prereqs-buttons, #summary-container Button { margin: 1; }
    """

    def __init__(self) -> None:
        super().__init__()
        self.root_path: Path = find_repo_root()
        self.plugin_root: Path = PLUGIN
        self.claude_md: Path | None = find_claude_md(self.root_path)
        self.in_md, in_file = load_all_values(self.root_path)
        self.existing_keys: dict[str, str] = {**in_file, **self.in_md}
        self.original_keys: dict[str, str] = dict(self.existing_keys)
        self.vocab: list[VocabKey] = discover_vocabulary(self.existing_keys)
        self.selected_prereqs: list[str] = []

    def on_mount(self) -> None:
        self.push_screen(DetectScreen())


# ---------------------------------------------------------------------------
# Agent mode: the same setup without the TUI. `scan` reports, `apply` writes.
# ---------------------------------------------------------------------------

def feature_map_status(root: Path, values: dict[str, str]) -> dict[str, Any]:
    raw = values.get("Feature map") or "FEATURE_MAP.md"
    quoted = re.search(r"`([^`]+)`", raw)
    rel = quoted.group(1) if quoted else raw.split(",")[0].strip()
    if rel.lower().startswith("n/a"):
        return {"path": None, "state": "n/a", "entries": 0}
    path = root / rel
    if not path.is_file():
        return {"path": rel, "state": "missing", "entries": 0}
    return {"path": rel, "state": "present", "entries": len(re.findall(r"^## ", path.read_text(), re.M))}


def scan_repo(root: Path) -> dict[str, Any]:
    claude_md = find_claude_md(root)
    in_md, in_file = load_all_values(root)
    existing = {**in_file, **in_md}
    overrides = load_json(root / ".claude" / "prereqs.json", {})
    vocab = discover_vocabulary(existing)
    return {
        "root": str(root),
        "claudeMd": str(claude_md) if claude_md else None,
        "instructionsFile": str(claude_md) if claude_md else None,
        "complete": not undefined_keys(vocab, existing),
        "undefinedKeys": undefined_keys(vocab, existing),
        "packageManager": detect_package_manager(root),
        "keys": [
            {"name": key.name, "concept": key.concept, "example": key.example,
             "value": existing.get(key.name, ""), "defined": bool(existing.get(key.name)),
             "home": claude_md.name if claude_md and key.name in in_md else ("repo-values.json" if key.name in in_file else None)}
            for key in vocab
        ],
        "missingPrereqs": [
            {"id": entry["id"], "mode": entry.get("mode"), "rule": entry.get("rule"),
             "path": entry["path"], "needsPath": "<" in entry["path"] or "+" in entry["path"],
             "ignored": False}
            for entry in missing_prereqs(PLUGIN, root)
        ],
        "missingPlugins": missing_plugins(),
        "hooks": guardians_hook_status(root),
        "featureMap": feature_map_status(root, existing),
        "pluginsNotEnabledLocally": local_enabled_plugins(root)["notEnabled"],
        "ignoredPrereqs": sorted(k for k, v in overrides.items() if v.get("ignore")),
    }


def split_pairs(items: list[str], flag: str) -> dict[str, str]:
    pairs: dict[str, str] = {}
    for item in items:
        name, separator, value = item.partition("=")
        if not separator or not name.strip():
            raise SystemExit(f"{flag} expects NAME=VALUE, got: {item!r}")
        pairs[name.strip()] = value.strip()
    return pairs


def apply_setup(root: Path, sets: dict[str, str], installs: list[str], ignores: list[str],
                paths: dict[str, str], dry_run: bool, plugins: list[str] | None = None) -> dict[str, Any]:
    import contextlib
    import difflib
    import io

    claude_md = find_claude_md(root) or root / "CLAUDE.md"
    text = claude_md.read_text() if claude_md.is_file() else "# Repo\n\n"
    in_md, in_file = load_all_values(root)
    original = {**in_file, **in_md}
    vocab = discover_vocabulary(original)
    vocabulary = {key.name for key in vocab}
    missing = undefined_keys(vocab, {**original, **sets})
    merged = {**original, **sets}
    routed = write_values(root, claude_md, merged, original, in_md, dry_run=True)
    new_text = upsert_orchestrator(text, {**in_md, **{k: merged[k] for k in routed["claudeMd"]}}, in_md)
    result: dict[str, Any] = {
        "dryRun": dry_run,
        "complete": not missing,
        "missingKeys": missing,
        "claudeMd": str(claude_md),
        "keysChanged": sorted(routed["claudeMd"] + routed["repoValues"]),
        "writtenTo": routed,
        "keysOutsideVocabulary": sorted(name for name in sets if name not in vocabulary),
        "claudeMdDiff": "".join(difflib.unified_diff(text.splitlines(True), new_text.splitlines(True), claude_md.name, claude_md.name)),
    }
    if missing and not dry_run:
        result["error"] = f"{len(missing)} vocabulary key(s) have no value; setup requires all of them. Nothing was written."
        return result
    overrides_path = root / ".claude" / "prereqs.json"
    overrides = load_json(overrides_path, {})
    for prereq_id in ignores:
        overrides.setdefault(prereq_id, {})["ignore"] = True
    for prereq_id, path in paths.items():
        overrides.setdefault(prereq_id, {})["path"] = path
    result["prereqOverrides"] = {key: overrides[key] for key in [*ignores, *paths]}
    log = io.StringIO()
    if not dry_run:
        write_values(root, claude_md, merged, original, in_md)
        if not claude_md.is_file():
            claude_md.write_text(new_text)
        if ignores or paths:
            overrides_path.parent.mkdir(parents=True, exist_ok=True)
            overrides_path.write_text(json.dumps(overrides, indent=2) + "\n")
    with contextlib.redirect_stdout(log):
        for prereq_id in installs:
            install_prereq(PLUGIN, root, prereq_id, dry_run)
    result["installLog"] = log.getvalue().splitlines()
    wanted = missing_plugins() if plugins == ["all"] else (plugins or [])
    result["pluginLog"] = install_plugins(wanted, dry_run)
    if plugins:
        result["pluginLog"] += enable_plugins_locally(root, dry_run)
    return result


def run_agent_mode(argv: list[str]) -> int:
    import argparse

    parser = argparse.ArgumentParser(prog="leo-setup.py", description="Leo plugin setup. No arguments opens the TUI.")
    sub = parser.add_subparsers(dest="command", required=True)
    scan = sub.add_parser("scan", help="print the vocabulary, current values and missing prerequisites as JSON")
    scan.add_argument("--root", type=Path, default=None)
    apply = sub.add_parser("apply", help="write keys and install prerequisites; prints a JSON result")
    apply.add_argument("--root", type=Path, default=None)
    apply.add_argument("--set", action="append", default=[], metavar="KEY=VALUE", help="Orchestrator key to set (repeatable)")
    apply.add_argument("--install", action="append", default=[], metavar="ID", help="prerequisite to install (repeatable)")
    apply.add_argument("--ignore", action="append", default=[], metavar="ID", help="opt a prerequisite out in .claude/prereqs.json")
    apply.add_argument("--path", action="append", default=[], metavar="ID=PATH", help="real path for a prerequisite with a placeholder path")
    apply.add_argument("--install-plugin", action="append", default=[], metavar="NAME", help="leo-agent-plugins plugin to install (repeatable); `all` installs every missing one")
    apply.add_argument("--global-settings", action="store_true", help="also merge the settings template (default agent leo-ctpo, model, permissions) and the guard hooks into ~/.claude/settings.json")
    apply.add_argument("--configure-tools", action="store_true", help="read the repo's gitignored .env and configure the adapter CLIs (Slack, Airtable, sentry-cli, fin, ldcli); prints key names and statuses, never a token")
    apply.add_argument("--dry-run", action="store_true", help="report the diff and files without writing")
    args = parser.parse_args(argv)
    root = (args.root or find_repo_root()).resolve()
    if args.command == "scan":
        print(json.dumps(scan_repo(root), indent=2))
        return 0
    result = apply_setup(root, split_pairs(args.set, "--set"), args.install, args.ignore,
                         split_pairs(args.path, "--path"), args.dry_run, args.install_plugin)
    if args.global_settings and not result.get("error"):
        result["globalSettingsLog"] = install_global_settings(args.dry_run)
    if args.configure_tools and not result.get("error"):
        result["toolsLog"] = configure_tools(root, args.dry_run)
    print(json.dumps(result, indent=2))
    return 1 if result.get("error") else 0


def main() -> None:
    if len(sys.argv) > 1 and sys.argv[1] != "tui":
        raise SystemExit(run_agent_mode(sys.argv[1:]))
    app = LeoSetupApp()
    result = app.run()
    if result == "applied":
        print("Setup complete.")
    else:
        print("Setup cancelled.")


if __name__ == "__main__":
    main()
