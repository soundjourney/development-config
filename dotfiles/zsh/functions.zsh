# ===== NODE UTILITIES =====
alias npmls='npm list --depth=0'

# ===== SYNC FUNCTIONS =====

sync_work() {
  echo "🔄 Syncing all development projects..."

  local original_location
  original_location="$(pwd)"
  local projects_synced=0
  local changes_found=false

  local repositories=(
    "$DEVROOT/development-config"
    "$DEVROOT/work-projects/craigslist-reposter"
    "$DEVROOT/work-projects/inventory-system-audit"
  )

  for repo in "${repositories[@]}"; do
    [[ -d "$repo" ]] || continue
    local repo_name
    repo_name="$(basename "$repo")"
    echo ""
    echo "📂 Checking: $repo_name"

    cd "$repo" || continue

    if [[ -d ".git" ]]; then
      local git_status
      git_status="$(git status --porcelain)"

      if [[ -n "$git_status" ]]; then
        changes_found=true
        echo "   📋 Changes found in $repo_name:"
        git status --short
        echo ""
        echo "   💬 Enter commit message for $repo_name:"
        echo "   (Press Enter for default: 'Work session sync')"
        echo -n "   → "
        read -r commit_message
        [[ -z "$commit_message" ]] && commit_message="Work session sync"

        git add .
        git commit -m "$commit_message"

        # IMPORTANT: relies on your repo's pushDefault (personal) unless you explicitly set otherwise
        git push && { echo "   🚀 Successfully synced $repo_name"; ((projects_synced++)); } || echo "   ❌ Failed to push $repo_name"
      else
        echo "   ⚪ No changes in $repo_name"
      fi
    else
      echo "   ⚠️  Not a Git repository: $repo_name"
    fi
  done

  cd "$original_location" || true

  echo ""
  echo "📊 Sync Summary:"
  if [[ "$changes_found" == true ]]; then
    echo "   Projects with changes pushed: $projects_synced"
  else
    echo "   ✅ All projects already up to date"
  fi
}

# Optional legacy names
alias sync-work='sync_work'
