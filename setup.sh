#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BRIDGE_SRC="$SCRIPT_DIR/bridge"
SKILL_SRC="$SCRIPT_DIR/skill/bridge"
INSTALL_DIR="$HOME/.local/bin"
INSTALL_PATH="$INSTALL_DIR/bridge"
CODEX_SKILL_DIR="$HOME/.codex/skills/bridge"
CLAUDE_SKILL_DIR="$HOME/.claude/skills/bridge"

usage() {
  cat <<'HELP'
bridge setup

Installs globally:
  - bridge CLI to ~/.local/bin/bridge
  - bridge config to ~/.bridge/config.toml
  - bridge skill to ~/.codex/skills/bridge
  - bridge skill to ~/.claude/skills/bridge

Usage:
  ./setup.sh
  ./setup.sh --force
  ./setup.sh --force --reset-config

After install:
  bridge doctor
  # or, when installed through npm:
  bridge setup
  # restart Codex/Claude sessions to pick up the skill if needed
HELP
}

force=0
reset_config=0
while [ $# -gt 0 ]; do
  case "${1:-}" in
    --force|-f) force=1 ;;
    --reset-config) reset_config=1 ;;
    --help|-h|help) usage; exit 0 ;;
    *) echo "unknown option: $1" >&2; usage >&2; exit 1 ;;
  esac
  shift
done

[ -f "$BRIDGE_SRC" ] || { echo "missing bridge executable: $BRIDGE_SRC" >&2; exit 1; }
[ -f "$SKILL_SRC/SKILL.md" ] || { echo "missing bridge skill: $SKILL_SRC/SKILL.md" >&2; exit 1; }
mkdir -p "$INSTALL_DIR"

if [ -e "$INSTALL_PATH" ] && [ "$force" -ne 1 ]; then
  echo "bridge already exists at $INSTALL_PATH"
  echo "rerun with --force to overwrite CLI and global skills"
  exit 1
fi

cp "$BRIDGE_SRC" "$INSTALL_PATH"
chmod +x "$INSTALL_PATH"
echo "installed bridge CLI: $INSTALL_PATH"
if [ "$reset_config" -eq 1 ] || [ ! -f "$HOME/.bridge/config.toml" ]; then
  if [ "$reset_config" -eq 1 ]; then
    "$INSTALL_PATH" config init --force >/dev/null
  else
    "$INSTALL_PATH" config init >/dev/null
  fi
  echo "installed bridge config: $HOME/.bridge/config.toml"
else
  echo "preserved bridge config: $HOME/.bridge/config.toml"
fi

install_skill() {
  local dest="$1"
  rm -rf "$dest"
  mkdir -p "$(dirname "$dest")"
  cp -R "$SKILL_SRC" "$dest"
  echo "installed bridge skill: $dest"
}

install_skill "$CODEX_SKILL_DIR"
install_skill "$CLAUDE_SKILL_DIR"

case ":$PATH:" in
  *":$INSTALL_DIR:"*) echo "bridge is on PATH" ;;
  *)
    echo
    echo "Add this to your shell rc if bridge is not found:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    ;;
esac

echo
echo "Try:"
echo "  bridge doctor"
echo
echo "Note: restart Codex/Claude sessions if they do not see the newly installed bridge skill."
