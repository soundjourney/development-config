# ===== PATH =====
export PATH="$HOME/.local/bin:$PATH"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

# ===== DEVROOT (supports ~/Development or ~/development) =====
if [[ -d "$HOME/Development" ]]; then
  export DEVROOT="$HOME/Development"
elif [[ -d "$HOME/development" ]]; then
  export DEVROOT="$HOME/development"
else
  export DEVROOT="$HOME/Development"
fi

# ===== PYENV =====
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/shims:$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init --path)"
  eval "$(pyenv init -)"
  eval "$(pyenv virtualenv-init -)"
fi

# ===== NVM =====
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
