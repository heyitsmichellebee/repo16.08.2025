# Deploy script for Cursor to GitHub (PowerShell version)
# This script automates the deployment process on Windows

Write-Host "🚀 Starting deployment from Cursor to GitHub..." -ForegroundColor Green

# Check if we're in a git repository
if (-not (Test-Path ".git")) {
    Write-Host "❌ Error: Not in a git repository" -ForegroundColor Red
    exit 1
}

# Get current branch
$CURRENT_BRANCH = git branch --show-current
Write-Host "📍 Current branch: $CURRENT_BRANCH" -ForegroundColor Yellow

# Check if there are uncommitted changes
$STATUS = git status --porcelain
if ($STATUS) {
    Write-Host "⚠️  Warning: You have uncommitted changes" -ForegroundColor Yellow
    Write-Host "📝 Current status:" -ForegroundColor Cyan
    git status --short
    
    $COMMIT_CHOICE = Read-Host "Do you want to commit these changes? (y/n)"
    if ($COMMIT_CHOICE -eq "y" -or $COMMIT_CHOICE -eq "Y") {
        $COMMIT_MSG = Read-Host "Enter commit message"
        git add .
        git commit -m "$COMMIT_MSG"
        Write-Host "✅ Changes committed" -ForegroundColor Green
    } else {
        Write-Host "❌ Deployment cancelled" -ForegroundColor Red
        exit 1
    }
}

# Push to GitHub
Write-Host "📤 Pushing to GitHub..." -ForegroundColor Cyan
git push origin $CURRENT_BRANCH

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host "🔄 GitHub Actions will now automatically deploy your changes" -ForegroundColor Cyan
    Write-Host "📊 Check the Actions tab in your repository for deployment status" -ForegroundColor Cyan
} else {
    Write-Host "❌ Failed to push to GitHub" -ForegroundColor Red
    exit 1
}

Write-Host "🎉 Deployment process completed!" -ForegroundColor Green 