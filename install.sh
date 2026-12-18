#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "$0")" && pwd -P)
copilot=${COPILOT_HOME:-"$HOME/.copilot"}
claude=${CLAUDE_CONFIG_DIR:-"$HOME/.claude"}
codex=${CODEX_HOME:-"$HOME/.codex"}

link() {
    local source=$1 target=$2
    if [[ -L "$target" && "$target" -ef "$source" ]]; then
        return
    fi
    if [[ -e "$target" || -L "$target" ]]; then
        printf 'Existing path: %s. Move it aside and rerun the installer.\n' "$target" >&2
        exit 1
    fi
    if [[ "$phase" == install ]]; then
        mkdir -p "$(dirname "$target")"
        ln -s "$source" "$target"
        printf 'Linked %s\n' "$target"
    fi
}

for phase in check install; do
    link "$root/instructions.md" "$copilot/copilot-instructions.md"
    link "$root/instructions.md" "$claude/CLAUDE.md"
    link "$root/instructions.md" "$codex/AGENTS.md"
    for skill in "$root"/skills/*; do
        for directory in "$copilot/skills" "$claude/skills" "$HOME/.agents/skills"; do
            link "$skill" "$directory/${skill##*/}"
        done
    done
done

printf 'tflow is linked. Start a new session to load it.\n'
