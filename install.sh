#!/bin/sh
# Install the consulting skills into one or more agent runtimes.
#
#   ./install.sh                     # everything: Claude, Hermes, Antigravity global, workspace
#   ./install.sh --claude --hermes   # only those
#   ./install.sh --workspace DIR     # project scope: DIR/.agents/skills (Codex + Antigravity)
#   ./install.sh --copy              # copy instead of symlink (needed for clouds/some FS)
#   ./install.sh --uninstall
#   ./install.sh --dry-run
#
# Symlinks mean `git pull` updates every runtime at once. Use --copy when the
# runtime runs elsewhere (container, remote) or symlinks are not permitted.

set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SRC_DIR="$REPO_DIR/skills"

MODE="link"
ACTION="install"
DRY=0
DO_CLAUDE=0; DO_HERMES=0; DO_ANTIGRAVITY=0; DO_WORKSPACE=0
WORKSPACE_DIR=""
EXPLICIT=0

usage() {
  sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'
  exit 0
}

for arg in "$@"; do
  case "$arg" in
    --claude) DO_CLAUDE=1; EXPLICIT=1 ;;
    --hermes) DO_HERMES=1; EXPLICIT=1 ;;
    --antigravity) DO_ANTIGRAVITY=1; EXPLICIT=1 ;;
    --workspace) DO_WORKSPACE=1; EXPLICIT=1 ;;
    --all) DO_CLAUDE=1; DO_HERMES=1; DO_ANTIGRAVITY=1; DO_WORKSPACE=1; EXPLICIT=1 ;;
    --copy) MODE="copy" ;;
    --link) MODE="link" ;;
    --uninstall) ACTION="uninstall" ;;
    --dry-run) DRY=1 ;;
    -h|--help) usage ;;
    --*) echo "unknown option: $arg" >&2; exit 2 ;;
    *) WORKSPACE_DIR="$arg" ;;
  esac
done

if [ "$EXPLICIT" -eq 0 ]; then
  DO_CLAUDE=1; DO_HERMES=1; DO_ANTIGRAVITY=1; DO_WORKSPACE=1
fi

[ -d "$SRC_DIR" ] || { echo "error: $SRC_DIR not found" >&2; exit 1; }

# workspace scope defaults to the current directory
if [ "$DO_WORKSPACE" -eq 1 ] && [ -z "$WORKSPACE_DIR" ]; then
  WORKSPACE_DIR=$(pwd)
fi

run() {
  if [ "$DRY" -eq 1 ]; then echo "  [dry-run] $*"; else "$@"; fi
}

install_into() {
  label="$1"; dest="$2"
  echo "== $label -> $dest"
  [ "$DRY" -eq 1 ] || mkdir -p "$dest"
  for skill in "$SRC_DIR"/*/; do
    [ -f "$skill/SKILL.md" ] || continue
    name=$(basename "$skill")
    target="$dest/$name"
    if [ "$ACTION" = "uninstall" ]; then
      if [ -L "$target" ] || [ -d "$target" ]; then
        run rm -rf "$target"
        echo "  removed $name"
      fi
    elif [ "$MODE" = "copy" ]; then
      run rm -rf "$target"
      run cp -R "$skill" "$target"
      echo "  copied  $name"
    else
      run ln -sfn "$skill" "$target"
      echo "  linked  $name"
    fi
  done
}

if [ "$DO_CLAUDE" -eq 1 ]; then
  install_into "Claude Code" "${HOME}/.claude/skills"
fi

if [ "$DO_HERMES" -eq 1 ]; then
  HERMES_HOME_DIR="${HERMES_HOME:-$HOME/.hermes}"
  install_into "Hermes" "${HERMES_HOME_DIR}/skills"
fi

if [ "$DO_ANTIGRAVITY" -eq 1 ]; then
  install_into "Antigravity (global)" "${HOME}/.gemini/config/skills"
fi

if [ "$DO_WORKSPACE" -eq 1 ]; then
  install_into "Project scope (Codex + Antigravity)" "${WORKSPACE_DIR}/.agents/skills"
fi

echo
if [ "$ACTION" = "uninstall" ]; then
  echo "Done. Removed from the selected locations."
else
  echo "Done ($MODE mode)."
  echo "Claude.ai web upload is separate: zip a single skill folder so SKILL.md is at the archive root."
fi
