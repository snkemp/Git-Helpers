# GittHelpers PowerShell Module

A PowerShell module providing git helpers focused on bare-repo + worktree workflows — ideal for parallel development across multiple features/hotfixes simultaneously.

## Installation

```powershell
Install-Module -Name GittHelpers
```

Or clone and import locally:

```powershell
Import-Module .\GittHelpers\GittHelpers.psd1
```

## Quick Start

```powershell
# Clone a repo as a bare repo with a 'main' worktree
gitt clone https://github.com/org/myrepo.git

# Start a new feature
gitt worktree add -Feature "login" -Description "Add OAuth login"

# Work in your worktree, then save and push
cd ..\feature\login-add-oauth-login
gitt save -Message "Implement OAuth login flow"

# Sync all branches from origin
gitt sync

# Remove a worktree and its branch
gitt worktree remove ..\feature\login-add-oauth-login

# Clean up branches with no worktree
gitt prune -DryRun
gitt prune
```

## Commands

| Command | Alias via `gitt` | Description |
|---|---|---|
| `Invoke-GitCloneBare` | `gitt clone` | Clone as bare repo, create worktrees, enforce good config |
| `New-GitWorktree` | `gitt worktree add` | Create worktree + branch with type prefix |
| `Remove-GitWorktree` | `gitt worktree remove` | Remove worktree and delete its branch |
| `Save-GitWorktree` | `gitt save` | Stage, commit, push, prune worktree |
| `Sync-GitBranches` | `gitt sync` | Fetch all, fast-forward branches, warn on conflicts |
| `Remove-StaleGitBranches` | `gitt prune` | Delete branches with no associated worktree |

## Branch Prefixes (`New-GitWorktree` / `gitt worktree add`)

| Parameter | Branch prefix |
|---|---|
| `-Feature` | `feature/` |
| `-Hotfix` | `hotfix/` |
| `-Release` | `release/` |
| `-Bug` | `bug/` |
| `-Temp` | `temp/` |

## License

Use Only — Copyright (c) 2026 snkemp. See [LICENSE](LICENSE).
