#!/usr/bin/env bash
set -euo pipefail

echo "Setting up bash"

TARGET_PROMPT="$HOME/git-prompt.sh"
GIT_PROMPT_URL="https://raw.githubusercontent.com/git/git/refs/heads/master/contrib/completion/git-prompt.sh"

# Fetch git-prompt.sh into home directory (if not exist)
if [ ! -f "$TARGET_PROMPT" ]; then
    echo "==> Downloading git-prompt.sh..."
    if command -v curl &> /dev/null; then
        if ! curl -fsSLo "$TARGET_PROMPT" "$GIT_PROMPT_URL"; then
            rm -f "$TARGET_PROMPT"
            echo "Error: Failed to download git-prompt.sh via curl." >&2
            exit 1
        fi
    elif command -v wget &> /dev/null; then
        if ! wget -qO "$TARGET_PROMPT" "$GIT_PROMPT_URL"; then
            rm -f "$TARGET_PROMPT"
            echo "Error: Failed to download git-prompt.sh via wget." >&2
            exit 1
        fi
    else
        echo "Error: Neither curl nor wget is available to download git-prompt.sh." >&2
        exit 1
    fi

    if [ ! -s "$TARGET_PROMPT" ]; then
        rm -f "$TARGET_PROMPT"
        echo "Error: Downloaded git-prompt.sh is empty." >&2
        exit 1
    fi
fi

echo "bash setup successfully"
