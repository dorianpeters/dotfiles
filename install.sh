#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
    local source="$DOTFILES_DIR/$1"
    local target="$2"
    mkdir -p "$(dirname "$target")"
    if [ -L "$target" ] && [ "$(readlink -f "$target")" = "$(readlink -f "$source")" ]; then
        echo "Already linked: $target"
        return
    fi
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo "Backing up existing $target to ${target}.bak"
        mv "$target" "${target}.bak"
    fi
    ln -s "$source" "$target"
    echo "Linked: $target -> $source"
}

link "AGENTS.md" "$HOME/AGENTS.md"

echo "Dotfiles setup complete!"
