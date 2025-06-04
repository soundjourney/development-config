# Development Environment Aliases
**Cross-Platform Alias Standards for iMac ↔ Windows PC Sync**

## Navigation Aliases
| Alias | Destination | Purpose |
|-------|-------------|---------|
| `dev` | ~/Development | Root development directory |
| `work` | ~/Development/work-projects | Work project directory |
| `personal` | ~/Development/personal-projects | Personal projects (iMac 
only) |
| `craigslist` | ~/Development/work-projects/craigslist-reposter | 
Craigslist automation project |
| `cl` | ~/Development/work-projects/craigslist-reposter | Short alias for 
craigslist |
| `kellar` | ~/Development/work-projects/inventory-system-audit | Kellar 
inventory audit project |
| `audit` | ~/Development/work-projects/inventory-system-audit | Short 
alias for kellar |

## Craigslist Automation
| Alias | Command | Purpose |
|-------|---------|---------|
| `editp` | edit.js --price (session-a) | Edit prices with session A |
| `editpb` | edit.js --price session-b | Edit prices with session B |
| `editpd` | edit.js --combo (session-a) | Edit price + description with 
session A |
| `editpdb` | edit.js --combo session-b | Edit price + description with 
session B |
| `editpdt` | edit.js --pdt (session-a) | Edit price + description + title 
with session A |
| `editpdtb` | edit.js --pdt session-b | Edit price + description + title 
with session B |
| `repost` | repost.js session-a | Repost with session A |
| `repostb` | repost.js session-b | Repost with session B |
| `auth` | authorize_sessions.js | Authenticate Craigslist sessions |

## Git Workflow
| Alias | Command | Purpose |
|-------|---------|---------|
| `gs` | git status | Check repository status |
| `ga` | git add . | Stage all changes |
| `gc` | git commit -m | Commit with message |
| `gp` | git push | Push to remote |
| `gl` | git log --oneline -10 | Show recent commits |
| `gd` | git diff | Show file differences |
| `sync-work` | add + commit + push | Quick sync workflow |

## System Utilities  
| Alias | Command | Purpose |
|-------|---------|---------|
| `ll` | ls -la / Get-ChildItem | Detailed file listing |
| `la` | ls -A / Get-ChildItem -Force | Show hidden files |
| `l` | ls -CF / Get-ChildItem | Simple file listing |
| `lz` | List aliases/functions | Show available aliases |

## Development Tools
| Alias | Command | Purpose |
|-------|---------|---------|
| `npmls` | npm list --depth=0 | Show local npm packages |
| `npmg` | npm list -g --depth=0 | Show global npm packages |

## Profile Management
| Alias | Platform | Command | Purpose |
|-------|----------|---------|---------|
| `nz` | iMac | nano ~/.zshrc | Edit zsh profile |
| `sz` | iMac | source ~/.zshrc | Reload zsh profile |
| `ep` | Windows | code $PROFILE | Edit PowerShell profile |
| `rpr` | Windows | . $PROFILE | Reload PowerShell profile |

## Kellar Audit Project
| Alias | Command | Purpose |
|-------|---------|---------|
| `audit-start` | npm run audit:start | Begin audit process |
| `export-airtable` | npm run export:airtable | Export Airtable data |

---

## Implementation Guide

### Missing from Windows PC PowerShell Profile:
Based on the comparison, your PC is missing these aliases:

```powershell
# === NAVIGATION SHORTCUTS === (ADD THESE)
function personal { Set-Location 
"$env:USERPROFILE\Development\personal-projects" }
function craigslist { Set-Location 
"$env:USERPROFILE\Development\work-projects\craigslist-reposter" }
function kellar { Set-Location 
"$env:USERPROFILE\Development\work-projects\inventory-system-audit" }

# === GIT SHORTCUTS === (ADD THIS)
function gd { git diff }

# === SYSTEM UTILITIES === (ADD THIS)
function l { Get-ChildItem }

# === DEVELOPMENT TOOLS === (ADD THIS)
function npmg { npm list -g --depth=0 }

# === PROFILE MANAGEMENT === (UPDATE THESE)
function nz { code ~/.zshrc }    # For when you're on iMac
function sz { source ~/.zshrc }  # For when you're on iMac
```

### Platform-Specific Notes:
- **personal**: Only needed on iMac (work PC doesn't need personal 
projects)
- **Welcome message**: Should mention both `cl` and `craigslist` options
- **sync-work**: PC version should say "from Windows PC", iMac version 
"from iMac"

---

**Last Updated**: June 4, 2025  
**Status**: ✅ iMac complete, 🔧 PC needs updates≈
