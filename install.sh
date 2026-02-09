#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
LINK_PATH="$BIN_DIR/starthere"

echo "Installing starthere..."

# Ensure ~/.local/bin exists
mkdir -p "$BIN_DIR"

# Remove existing symlink if present
if [[ -L "$LINK_PATH" ]]; then
  rm "$LINK_PATH"
fi

# Create symlink
ln -s "$SCRIPT_DIR/bin/starthere" "$LINK_PATH"
echo "  Linked: $LINK_PATH → $SCRIPT_DIR/bin/starthere"

# Check if ~/.local/bin is in PATH
if ! echo "$PATH" | tr ':' '\n' | grep -q "$BIN_DIR"; then
  echo ""
  echo "  Warning: $BIN_DIR is not in your PATH."
  echo "  Add this to your shell profile:"
  echo "    export PATH=\"\$HOME/.local/bin:\$PATH\""
fi

# Check for gum
if ! command -v gum >/dev/null 2>&1; then
  echo ""
  echo "  Installing gum (terminal UI library)..."
  if command -v brew >/dev/null 2>&1; then
    brew install gum
  else
    echo "  gum not found and brew not available."
    echo "  Install gum manually: https://github.com/charmbracelet/gum#installation"
  fi
fi

echo ""
echo "Done! Run 'starthere' to scaffold a new idea project."
