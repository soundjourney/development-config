#!/usr/bin/env bash
# iMac system audit — Intel, macOS 12, Homebrew at /usr/local, pyenv
set -euo pipefail

OUT="$(cd "$(dirname "$0")" && pwd)"

# macOS + hardware
sw_vers > "$OUT/macos_version.txt"
system_profiler SPHardwareDataType > "$OUT/hardware.txt" 2>/dev/null || true

# Shell
zsh --version > "$OUT/zsh_version.txt"

# Git
git --version > "$OUT/git_version.txt"
git config --global --list > "$OUT/git_global_config.txt" 2>/dev/null || true

# Homebrew (Intel path: /usr/local)
if command -v brew >/dev/null 2>&1; then
    brew --version > "$OUT/homebrew_version.txt"
    brew list --formula > "$OUT/homebrew_formulae.txt"
    brew list --cask > "$OUT/homebrew_casks.txt"
    brew bundle dump --file="$OUT/Brewfile" --force 2>/dev/null || true
fi

# Python
python3 --version > "$OUT/python_version.txt" 2>&1 || true
command -v pyenv >/dev/null 2>&1 && pyenv versions > "$OUT/pyenv_versions.txt" 2>&1 || true
command -v pipx  >/dev/null 2>&1 && pipx list > "$OUT/pipx_list.txt" 2>&1 || true
command -v uv    >/dev/null 2>&1 && uv --version > "$OUT/uv_version.txt" 2>&1 || true
command -v uv    >/dev/null 2>&1 && uv tool list > "$OUT/uv_tools.txt" 2>&1 || true

# Node
command -v node >/dev/null 2>&1 && node -v > "$OUT/node_version.txt" || true
command -v npm  >/dev/null 2>&1 && npm -v > "$OUT/npm_version.txt" || true
command -v pnpm >/dev/null 2>&1 && pnpm -v > "$OUT/pnpm_version.txt" || true
command -v pnpm >/dev/null 2>&1 && pnpm list -g --depth=0 > "$OUT/pnpm_global_packages.txt" 2>/dev/null || true

# Go
command -v go >/dev/null 2>&1 && go version > "$OUT/go_version.txt" || true

# Docker
command -v docker >/dev/null 2>&1 && docker --version > "$OUT/docker_version.txt" || true

# Claude Code
command claude --version > "$OUT/claude_code_version.txt" 2>&1 || true

# VS Code
command -v code >/dev/null 2>&1 && code --list-extensions > "$OUT/vscode_extensions.txt" 2>/dev/null || true

# MCP config
MCP_CONFIG="$HOME/Library/Application Support/Claude/claude_desktop_config.json"
[ -f "$MCP_CONFIG" ] && cp "$MCP_CONFIG" "$OUT/claude_desktop_mcp_config.json" || true

# SSH hosts
grep -E '^Host ' ~/.ssh/config 2>/dev/null | awk '{print $2}' > "$OUT/ssh_hosts.txt" || true

# Git remotes across dev repos
{
    echo "# Git remotes — iMac $(date +%Y-%m-%d)"
    find ~/Development -maxdepth 3 -name ".git" -type d 2>/dev/null | sort | while read gitdir; do
        dir="${gitdir%/.git}"
        echo ""
        echo "## $(basename "$dir")"
        git -C "$dir" remote -v 2>/dev/null || true
    done
} > "$OUT/git_remotes.txt"

# Dotfiles state
git -C ~/.dotfiles log --oneline -10 > "$OUT/dotfiles.txt" 2>/dev/null || true

echo "Audit written to $OUT"
ls "$OUT" | grep -v collect-imac.sh
