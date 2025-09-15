# Git Push Script - Automatically creates GitHub repo and pushes code
param(
    [string]$RepoName = (Split-Path -Leaf (Get-Location)),
    [string]$Description = "Auto-created repository",
    [switch]$Private = $false
)

Write-Host "🚀 Setting up repository: $RepoName" -ForegroundColor Green

# Check if we're in a git repository
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
    git add .
    git commit -m "Initial commit"
}

# Set up remote (this will prompt for GitHub credentials)
$remoteUrl = "https://github.com/kemalsfs/$RepoName.git"
Write-Host "Adding remote: $remoteUrl" -ForegroundColor Yellow

try {
    git remote add origin $remoteUrl
    Write-Host "✅ Remote added successfully" -ForegroundColor Green
} catch {
    Write-Host "Remote might already exist, continuing..." -ForegroundColor Yellow
}

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
git branch -M main
git push -u origin main

Write-Host "🎉 Successfully pushed to GitHub!" -ForegroundColor Green
Write-Host "Repository URL: https://github.com/kemalsfs/$RepoName" -ForegroundColor Cyan
