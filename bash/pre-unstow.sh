#!/usr/bin/env bash
set -euo pipefail

echo "Removing bash configuration..."

# Remove git-prompt.sh from home directory
TARGET_PROMPT="$HOME/git-prompt.sh"
if [ -f "$TARGET_PROMPT" ]; then
    echo "==> Removing $TARGET_PROMPT..."
    rm "$TARGET_PROMPT"
fi

echo "==> Pre-unstow tasks completed successfully!"
