#!/bin/bash
set -e

# Claude Code 2.1.177 (darwin-x64) offline installer
# Usage: bash install.sh [npm-global-prefix]

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TARBALL="$SCRIPT_DIR/packages/claude-code-2.1.177.tgz"

if [ ! -f "$TARBALL" ]; then
    echo "ERROR: Tarball not found at $TARBALL"
    exit 1
fi

# Determine npm global prefix
if [ -n "$1" ]; then
    PREFIX="$1"
else
    PREFIX=$(npm config get prefix 2>/dev/null || echo "")
    if [ -z "$PREFIX" ]; then
        echo "ERROR: Cannot determine npm prefix. Pass it as argument:"
        echo "  bash install.sh /path/to/npm/global"
        exit 1
    fi
fi

NODE_MODULES="$PREFIX/lib/node_modules"
BIN_DIR="$PREFIX/bin"

echo "=== Claude Code 2.1.177 Offline Installer ==="
echo "npm prefix: $PREFIX"
echo "node_modules: $NODE_MODULES"
echo "bin: $BIN_DIR"
echo ""

# Remove existing installation
if [ -d "$NODE_MODULES/@anthropic-ai/claude-code" ]; then
    echo "Removing existing installation..."
    rm -rf "$NODE_MODULES/@anthropic-ai/claude-code"
fi
if [ -d "$NODE_MODULES/@anthropic-ai/claude-code-darwin-x64" ]; then
    rm -rf "$NODE_MODULES/@anthropic-ai/claude-code-darwin-x64"
fi

# Ensure target directory exists
mkdir -p "$NODE_MODULES/@anthropic-ai"

# Extract
echo "Extracting claude-code..."
tar xzf "$TARBALL" -C "$NODE_MODULES/@anthropic-ai/"

# Create bin symlink
echo "Creating bin symlink..."
mkdir -p "$BIN_DIR"
ln -sf "../lib/node_modules/@anthropic-ai/claude-code/bin/claude.exe" "$BIN_DIR/claude"
chmod +x "$BIN_DIR/claude"

# Run postinstall
echo "Running postinstall..."
node "$NODE_MODULES/@anthropic-ai/claude-code/install.cjs"

# Verify
echo ""
if [ -x "$BIN_DIR/claude" ]; then
    echo "✓ Installation complete!"
    echo ""
    "$BIN_DIR/claude" --version
    echo ""
    echo "Claude Code is available at: $BIN_DIR/claude"
else
    echo "✗ Installation failed — binary not found at $BIN_DIR/claude"
    exit 1
fi
