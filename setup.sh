#!/bin/sh
# 새 맥 기초 설정. 여러 번 돌려도 안전하다.
set -eu
cd "$(dirname "$0")"

# --- Git
git config --global user.name "BookShelf"
git config --global user.email "97891921+seunghyeoks@users.noreply.github.com"

# --- Homebrew
if ! command -v brew >/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# --- Claude Code (기존 settings.json 이 있으면 건드리지 않는다)
command -v claude >/dev/null || curl -fsSL https://claude.ai/install.sh | bash
mkdir -p ~/.claude
[ -e ~/.claude/settings.json ] || cp claude/settings.json ~/.claude/settings.json
