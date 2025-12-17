# ===== NAVIGATION =====
alias dev='cd "$DEVROOT"'
alias work='cd "$DEVROOT/work-projects"'
alias personal='cd "$DEVROOT/personal-projects"'
alias sort='cd "$DEVROOT/personal-projects/sortsavvy" && source venv/bin/activate'

# ===== PROJECT SHORTCUTS =====
alias audit='cd "$DEVROOT/work-projects/inventory-system-audit"'
alias cl='cd "$DEVROOT/work-projects/craigslist-reposter"'
alias sov='cd "$DEVROOT/personal-projects/sovereignty-chronicles"'
alias audio='cd "$DEVROOT/personal-projects/audio-transcriber"'
alias transcribe='"$DEVROOT/personal-projects/audio-transcriber/script/transcribe.sh"'

# ===== SOVEREIGNTY CHRONICLES =====
alias sovcomp='(cd "$DEVROOT/personal-projects/sovereignty-chronicles/scripts" && python3 compile_sc_full_archive_md.py)'

# ===== CRAIGSLIST SUITE =====
alias auth='(cd "$DEVROOT/work-projects/craigslist-reposter" && node scripts/authorize_sessions.js)'
alias repost='(cd "$DEVROOT/work-projects/craigslist-reposter" && node scripts/repost.js)'
alias edit='(cd "$DEVROOT/work-projects/craigslist-reposter" && node scripts/edit.js)'
alias scrape='(cd "$DEVROOT/work-projects/craigslist-reposter" && node scripts/scrape-dashboard-titles.js)'

# ===== OTHER WORK =====
alias condox='python3 "$DEVROOT/work-projects/docx-converter/script/convert-docx.py"'

# ===== GIT =====
alias gs='git status'
alias ga='git add .'
alias gc='git commit -m'
alias gl='git log --oneline -10'
alias gd='git diff'

# Safer pushes (personal vs work)
ppush () { git push origin HEAD; }
kpush () { git push work   HEAD; }

# ===== UTILITIES =====
alias ll='ls -la'
alias la='ls -A'
alias l='ls -CF'

# Edit/reload configs
alias nz='nano ~/.zshrc'
alias nza='nano ~/.config/zsh/aliases.zsh'
alias nzf='nano ~/.config/zsh/functions.zsh'
alias sz='source ~/.zshrc'
