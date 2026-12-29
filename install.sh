#!/usr/bin/env bash
set -eu
cd "$(dirname "$0")"
install -vDm755 dlog "$HOME/.local/bin/dlog"
install -vDm644 skills/dlog/SKILL.md "$HOME/.claude/skills/dlog/SKILL.md"
install -vDm644 skills/dlog/SKILL.md "${CODEX_HOME:-$HOME/.codex}/skills/dlog/SKILL.md"
echo 'In Codex, try $dlog Fixed login timeout'
