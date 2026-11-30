#!/usr/bin/env bash
# Installs or syncs all 229 skills globally for Antigravity, Claude Code, or Gemini CLI.
# Usage: ./install.sh [antigravity|claude|gemini|all]

set -euo pipefail

TARGET="${1:-antigravity}"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install_to() {
    local dest="$1"
    mkdir -p "$dest"
    local count=0
    for dir in "$REPO_ROOT"/*/; do
        [ -d "$dir" ] || continue
        if [ -f "${dir}SKILL.md" ]; then
            local name
            name="$(basename "$dir")"
            rm -rf "${dest:?}/${name}"
            cp -R "$dir" "${dest}/${name}"
            count=$((count + 1))
        fi
    done
    echo "Installed $count skills to $dest"
}

case "$TARGET" in
    antigravity)
        install_to "$HOME/.gemini/config/skills"
        ;;
    claude)
        install_to "$HOME/.claude/skills"
        ;;
    gemini)
        install_to "$HOME/.gemini/skills"
        ;;
    all)
        install_to "$HOME/.gemini/config/skills"
        install_to "$HOME/.claude/skills"
        install_to "$HOME/.gemini/skills"
        ;;
    *)
        echo "Usage: $0 [antigravity|claude|gemini|all]"
        exit 1
        ;;
esac
