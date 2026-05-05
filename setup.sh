#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BRIDGE_SRC="$SCRIPT_DIR/bridge"
INSTALL_DIR="$HOME/.local/bin"
INSTALL_PATH="$INSTALL_DIR/bridge"

usage() {
  cat <<'HELP'
bridge setup

Installs bridge globally to ~/.local/bin/bridge.

Usage:
  ./setup.sh
  ./setup.sh --force

After install:
  bridge start --attach
  bridge bootstrap
HELP
}

force=0
case "${1:-}" in
  "") ;;
  --force|-f) force=1 ;;
  --help|-h|help) usage; exit 0 ;;
  *) echo "unknown option: $1" >&2; usage >&2; exit 1 ;;
esac

[ -f "$BRIDGE_SRC" ] || { echo "missing bridge executable: $BRIDGE_SRC" >&2; exit 1; }
mkdir -p "$INSTALL_DIR"

if [ -e "$INSTALL_PATH" ] && [ "$force" -ne 1 ]; then
  echo "bridge already exists at $INSTALL_PATH"
  echo "rerun with --force to overwrite"
  exit 1
fi

cp "$BRIDGE_SRC" "$INSTALL_PATH"
chmod +x "$INSTALL_PATH"

echo "installed bridge globally: $INSTALL_PATH"

case ":$PATH:" in
  *":$INSTALL_DIR:"*)
    echo "bridge is on PATH"
    ;;
  *)
    echo
    echo "Add this to your shell rc if bridge is not found:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    ;;
esac

echo
echo "Try:"
echo "  bridge doctor"
echo "  bridge start --attach"
