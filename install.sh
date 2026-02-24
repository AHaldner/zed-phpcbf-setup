#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ZSHRC="$HOME/.zshrc"
MARKER="# zed-phpcbf setup"

# Check that lua is available
if ! command -v lua &>/dev/null; then
    echo "Error: lua is not installed or not on your PATH." >&2
    exit 1
fi

# Check if already installed
if grep -qF "$MARKER" "$ZSHRC" 2>/dev/null; then
    echo "setup-phpcbf is already installed in $ZSHRC — nothing to do."
    exit 0
fi

cat >> "$ZSHRC" << EOF

$MARKER
setup-phpcbf() {
    lua "$REPO_DIR/setup.lua" "\$@"
}
EOF

echo "Installed setup-phpcbf to $ZSHRC"
echo "Run 'source ~/.zshrc' or open a new terminal to start using it."
