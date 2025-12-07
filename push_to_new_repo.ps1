# Script to safely push CODEX to a new GitHub repository
# Usage: .\push_to_new_repo.ps1 https://github.com/USERNAME/NEW-REPO.git

param(
    [Parameter(Mandatory=$true)]
    [string]$NewRepoUrl
)

Write-Host "🚀 Preparing to push to new repository..." -ForegroundColor Cyan

# Check if .env exists and warn
if (Test-Path ".env") {
    Write-Host "⚠️  Warning: .env file exists but is in .gitignore (safe)" -ForegroundColor Yellow
}

# Show what will be pushed
Write-Host "`n📦 Files that will be pushed:" -ForegroundColor Green
git ls-files | Select-Object -First 10
Write-Host "... and more"

# Verify .env is NOT tracked
$envTracked = git ls-files | Select-String "^\.env$"
if ($envTracked) {
    Write-Host "`n❌ ERROR: .env is tracked by git!" -ForegroundColor Red
    Write-Host "Run: git rm --cached .env" -ForegroundColor Yellow
    exit 1
}

Write-Host "`n✅ .env is NOT tracked (safe)" -ForegroundColor Green

# Add remote
Write-Host "`n🔗 Adding remote repository..." -ForegroundColor Cyan
git remote add new-origin $NewRepoUrl 2>$null

# Push
Write-Host "`n⬆️  Pushing to new repository..." -ForegroundColor Cyan
git push new-origin master

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ Successfully pushed to new repository!" -ForegroundColor Green
    Write-Host "Repository: $NewRepoUrl" -ForegroundColor Cyan
} else {
    Write-Host "`n❌ Push failed. Check error message above." -ForegroundColor Red
}
