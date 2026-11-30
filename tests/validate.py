"""Validate the Claude Power Pack marketplace.

Offline (default): checks the manifest's structure, pins and that plugins.txt matches it.
--online: also confirms every pinned commit (and sub-folder) exists upstream. Needs git and network.

Run: python tests/validate.py [--online]
"""
import json
import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
MANIFEST = ROOT / ".claude-plugin" / "marketplace.json"
PLUGINS_TXT = ROOT / "plugins.txt"

CATEGORIES = {"workflow", "design", "security", "research", "writing", "backend"}
NAME_RE = re.compile(r"^[a-z0-9][a-z0-9-]{0,63}$")
SHA_RE = re.compile(r"^[0-9a-f]{40}$")
URL_RE = re.compile(r"^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+\.git$")
PATH_RE = re.compile(r"^[A-Za-z0-9_.-]+(/[A-Za-z0-9_.-]+)*$")


def load_manifest():
    return json.loads(MANIFEST.read_text(encoding="utf-8"))


def load_plugins_txt():
    rows = []
    for line in PLUGINS_TXT.read_text(encoding="utf-8").splitlines():
        line = line.strip()
        if line and not line.startswith("#"):
            rows.append(tuple(line.split()))
    return rows


def check_offline(manifest):
    errors = []
    if manifest.get("name") != "claude-power-pack":
        errors.append("marketplace name must be 'claude-power-pack' (the install scripts use it)")
    plugins = manifest.get("plugins", [])
    if not plugins:
        errors.append("no plugins listed")
    seen = set()
    for p in plugins:
        name = p.get("name", "<missing>")
        where = f"plugin '{name}'"
        if not NAME_RE.match(name):
            errors.append(f"{where}: invalid name")
        if name in seen:
            errors.append(f"{where}: duplicate name")
        seen.add(name)
        if p.get("category") not in CATEGORIES:
            errors.append(f"{where}: category must be one of {sorted(CATEGORIES)}")
        if not p.get("description"):
            errors.append(f"{where}: missing description")
        src = p.get("source")
        if not isinstance(src, dict):
            errors.append(f"{where}: source must point to an upstream repo (no local copies)")
            continue
        if src.get("source") not in ("url", "git-subdir"):
            errors.append(f"{where}: source type must be 'url' or 'git-subdir'")
        if not URL_RE.match(src.get("url", "")):
            errors.append(f"{where}: url must be https://github.com/<owner>/<repo>.git")
        if not SHA_RE.match(src.get("sha", "")):
            errors.append(f"{where}: must be pinned to a full 40-char commit sha")
        if src.get("source") == "git-subdir":
            path = src.get("path", "")
            if not PATH_RE.match(path) or ".." in path.split("/"):
                errors.append(f"{where}: git-subdir path must be a plain relative path")

    txt = load_plugins_txt()
    manifest_rows = [(p.get("name"), p.get("category")) for p in plugins]
    if [r[:2] for r in txt] != manifest_rows:
        errors.append("plugins.txt does not match marketplace.json (same names, categories and order required)")
    return errors


def check_online(manifest):
    errors = []
    with tempfile.TemporaryDirectory() as tmp:
        for p in manifest["plugins"]:
            src = p["source"]
            repo = Path(tmp) / p["name"]
            subprocess.run(["git", "init", "-q", "--bare", str(repo)], check=True)
            fetch = subprocess.run(
                ["git", "-C", str(repo), "fetch", "-q", "--depth", "1", "--filter=blob:none", src["url"], src["sha"]],
                capture_output=True, text=True, timeout=180,
            )
            if fetch.returncode != 0:
                errors.append(f"plugin '{p['name']}': commit {src['sha'][:12]} not fetchable from {src['url']}")
                continue
            if src["source"] == "git-subdir":
                tree = subprocess.run(
                    ["git", "-C", str(repo), "cat-file", "-t", f"{src['sha']}:{src['path']}"],
                    capture_output=True, text=True,
                )
                if tree.stdout.strip() != "tree":
                    errors.append(f"plugin '{p['name']}': folder '{src['path']}' missing at {src['sha'][:12]}")
            print(f"  ok  {p['name']}")
    return errors


def main():
    manifest = load_manifest()
    errors = check_offline(manifest)
    if not errors and "--online" in sys.argv:
        print("Checking pinned commits upstream...")
        errors += check_online(manifest)
    if errors:
        print("FAIL")
        for e in errors:
            print(f"  - {e}")
        return 1
    print(f"PASS: {len(manifest['plugins'])} plugins valid")
    return 0


if __name__ == "__main__":
    sys.exit(main())
