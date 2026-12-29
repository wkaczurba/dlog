#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
install -Dm755 dlog "$HOME/.local/bin/dlog"
for app in claude codex; do
    install -Dm644 skills/dlog/SKILL.md "$HOME/.$app/skills/dlog/SKILL.md"
done
