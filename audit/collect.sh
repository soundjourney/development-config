#!/usr/bin/env bash
set -euo pipefail

OUT="$HOME/development/development-config/audit"
mkdir -p "$OUT"

sw_vers > "$OUT/macos_version.txt"
zsh --version > "$OUT/zsh_version.txt"
git --version > "$OUT/git_version.txt"

python3 --version > "$OUT/python_version.txt" 2>&1 || true
command -v pyenv >/dev/null 2>&1 && pyenv versions > "$OUT/pyenv_versions.txt" || true
command -v pipx  >/dev/null 2>&1 && pipx list > "$OUT/pipx_list.txt" || true

command -v node >/dev/null 2>&1 && node -v > "$OUT/node_version.txt" || true
command -v npm  >/dev/null 2>&1 && npm -v  > "$OUT/npm_version.txt" || true
command -v nvm  >/dev/null 2>&1 && bash -lc "nvm list" > "$OUT/nvm_list.txt" 2>&1 || true
