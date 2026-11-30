#!/usr/bin/env bash
# Installs the Claude Power Pack plugins into Claude Code.
#
#   ./install.sh                          # everything except "backend"
#   ./install.sh --only design,security   # just those categories
#   ./install.sh --skip taskmaster        # everything but one plugin (comma-separated list ok)
#   ./install.sh --repo someone/claude-power-pack   # use the GitHub copy instead of this folder
#   ./install.sh --include-backend --dry-run --yes
set -euo pipefail

MARKETPLACE="claude-power-pack"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CATEGORIES=" workflow design security research writing backend "
REPO="$SCRIPT_DIR"; ONLY=""; SKIP=""; BACKEND=0; DRY=0; YES=0

die() { echo "error: $*" >&2; exit 1; }

while [ $# -gt 0 ]; do
  case "$1" in
    --repo) REPO="${2:?}"; shift 2 ;;
    --only) ONLY=",${2:?},"; shift 2 ;;
    --skip) SKIP=",${2:?},"; shift 2 ;;
    --include-backend) BACKEND=1; shift ;;
    --dry-run) DRY=1; shift ;;
    --yes|-y) YES=1; shift ;;
    -h|--help) sed -n '2,8p' "$0"; exit 0 ;;
    *) die "unknown option: $1" ;;
  esac
done

# Repo must be an existing local folder or a plain GitHub owner/name.
if [ ! -d "$REPO" ] && ! printf '%s' "$REPO" | grep -Eq '^[A-Za-z0-9][A-Za-z0-9_.-]*/[A-Za-z0-9][A-Za-z0-9_.-]*$'; then
  die "--repo must be a local folder or a GitHub 'owner/name'. Got: $REPO"
fi
case "$ONLY" in *",backend,"*) BACKEND=1 ;; esac

selected=()
while read -r name cat _; do
  case "$name" in ''|\#*) continue ;; esac
  printf '%s' "$name" | grep -Eq '^[a-z0-9][a-z0-9-]{0,63}$' || die "bad plugin name in plugins.txt: $name"
  case "$CATEGORIES" in *" $cat "*) ;; *) die "bad category in plugins.txt: $cat" ;; esac
  [ -n "$ONLY" ] && case "$ONLY" in *",$cat,"*) ;; *) continue ;; esac
  case "$SKIP" in *",$name,"*) continue ;; esac
  [ "$cat" = "backend" ] && [ "$BACKEND" -eq 0 ] && continue
  selected+=("$name")
  printf '  %-24s %s\n' "$name" "$cat"
done < "$SCRIPT_DIR/plugins.txt"

[ ${#selected[@]} -gt 0 ] || die "nothing selected"
echo "Claude Power Pack will install ${#selected[@]} plugins (listed above) from their original GitHub repos (pinned commits)."
echo "Plugins can run code on your machine (hooks, MCP servers). Review SECURITY.md first."

if [ "$DRY" -eq 1 ]; then
  echo "[dry run] claude plugin marketplace add $REPO"
  for n in "${selected[@]}"; do echo "[dry run] claude plugin install $n@$MARKETPLACE"; done
  exit 0
fi

command -v claude >/dev/null 2>&1 || die "the 'claude' CLI was not found on PATH. Install Claude Code first: https://code.claude.com"
if [ "$YES" -eq 0 ]; then
  read -r -p "Continue? [y/N] " answer
  case "$answer" in y|Y|yes|YES) ;; *) echo "Cancelled."; exit 1 ;; esac
fi

claude plugin marketplace add "$REPO" || die "could not add the marketplace from $REPO"

failed=()
for n in "${selected[@]}"; do
  echo "-> $n"
  claude plugin install "$n@$MARKETPLACE" || failed+=("$n")
done

echo
echo "Installed $(( ${#selected[@]} - ${#failed[@]} )) of ${#selected[@]}. Restart Claude Code to load them."
if [ ${#failed[@]} -gt 0 ]; then echo "Failed: ${failed[*]}" >&2; exit 1; fi
