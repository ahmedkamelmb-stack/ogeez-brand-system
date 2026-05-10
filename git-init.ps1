# OGeez Brand System — Git Init + Push Script
# Run this from PowerShell on Windows after the repo is built.
#
# This script handles the sandbox-vs-Windows file-permission edge case
# (the same one that hit v3 yesterday — Linux sandbox creates locks Windows
# git can't read). The cure is to nuke the .git folder if present and re-init
# fresh from Windows.

$ErrorActionPreference = "Stop"
$base = $PSScriptRoot
Set-Location $base

Write-Host "OGeez Brand System — Git init + commit + push"
Write-Host "Working directory: $base"
Write-Host ""

# 1. Nuke any stale .git from the sandbox
if (Test-Path ".git") {
    Write-Host "Removing stale .git folder..."
    Remove-Item -Recurse -Force .git
}

# 2. Init fresh on main branch
Write-Host "Initializing fresh git repo on main..."
git init -b main | Out-Null

# 3. Optional: set user info if not already set globally
if ((git config user.email).Trim() -eq "") {
    git config user.email "ahmedkamelmb@gmail.com"
    git config user.name  "Ahmed Kamel"
}

# 4. Stage everything
Write-Host "Staging files..."
git add -A

# 5. Commit
Write-Host "Committing v1.0.0..."
$msg = @"
v1.0.0 - clean cut: original palette restored, restraint deployment ruled, Claude Design handoff packaged

Replaces v3. Three corrections on top of v3 architecture:
- Original Electric Green / Ultramarine / Epink palette restored as the brand spine.
- Restraint posture moved to deployment rules (one signal per artifact in house).
- Imagery (4 mood plates), motion video (3 bumper plates), HeyGen explainer, and
  Claude Design handoff package all added.

Verbal layer ported clean from v3 (manifesto + voice + register-matrix +
positioning). Architecture (3-layer tokens, 6 contexts, 14 deck layouts,
motion-as-first-class, parametric mouth, bilingual parity) preserved.
"@
git commit -m $msg

# 6. Show the result
Write-Host ""
Write-Host "Commit log:"
git log --oneline -3
Write-Host ""

# 7. Wire to GitHub remote (use the existing v3 remote URL by default; change if needed)
$remote = "https://github.com/ahmedkamelmb-stack/ogeez-brand-system.git"
Write-Host "Adding remote: $remote"
Write-Host "(If you want to push to the existing ogeezv3 repo instead, edit this file."
Write-Host " Or create a new repo at https://github.com/new called 'ogeez-brand-system' first.)"
Write-Host ""

# Don't auto-add and push — that requires the user to confirm the remote exists.
# Comment out the next two lines and run them by hand once the GitHub repo is created:
#   git remote add origin $remote
#   git push -u origin main

Write-Host "Next steps:"
Write-Host "  1. Create a new GitHub repo at https://github.com/new called 'ogeez-brand-system'"
Write-Host "  2. Run:   git remote add origin $remote"
Write-Host "  3. Run:   git push -u origin main"
Write-Host ""
Write-Host "Done. Local commit ready to push."
