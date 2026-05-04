#!/bin/pwsh

# Daily Housemaid Task App - Push to GitHub
# This script will initialize git and push your code to GitHub

Write-Host "🚀 Pushing Daily Housemaid Task App to GitHub..." -ForegroundColor Cyan
Write-Host ""

# Configuration
$GITHUB_URL = "https://github.com/ranjith734735/day-to-day-task.git"
$BRANCH = "main"
$COMMIT_MESSAGE = "Initial commit: Daily housemaid task scheduler app with morning, afternoon, and evening tasks"

# Check if Git is installed
Write-Host "📋 Checking if Git is installed..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "✅ Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Git is not installed. Please install Git first from: https://git-scm.com/download/win" -ForegroundColor Red
    exit 1
}

# Navigate to project folder
cd "C:\Users\admin\Documents\my app\todo_app"

# Step 1: Initialize Git
Write-Host ""
Write-Host "Step 1️⃣  Initializing Git repository..." -ForegroundColor Yellow
git init

# Step 2: Configure Git (if needed)
Write-Host ""
Write-Host "Step 2️⃣  Configuring Git..." -ForegroundColor Yellow
$userName = git config user.name
if ([string]::IsNullOrEmpty($userName)) {
    Write-Host "Setting up Git user config..." -ForegroundColor Cyan
    git config user.name "GitHub User"
    git config user.email "user@github.com"
} else {
    Write-Host "Git user already configured: $userName" -ForegroundColor Green
}

# Step 3: Add all files
Write-Host ""
Write-Host "Step 3️⃣  Adding all files to Git..." -ForegroundColor Yellow
git add .

# Step 4: Create commit
Write-Host ""
Write-Host "Step 4️⃣  Creating initial commit..." -ForegroundColor Yellow
git commit -m "$COMMIT_MESSAGE"

# Step 5: Add remote
Write-Host ""
Write-Host "Step 5️⃣  Adding remote repository..." -ForegroundColor Yellow
git remote add origin $GITHUB_URL 2>$null  # Suppress error if remote already exists
git remote set-url origin $GITHUB_URL      # Update if it already exists

# Step 6: Set branch name
Write-Host ""
Write-Host "Step 6️⃣  Setting branch to main..." -ForegroundColor Yellow
git branch -M $BRANCH

# Step 7: Push to GitHub
Write-Host ""
Write-Host "Step 7️⃣  Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "Note: You may be prompted to authenticate with GitHub" -ForegroundColor Cyan
Write-Host ""
git push -u origin $BRANCH

# Success message
Write-Host ""
Write-Host "✅ Success! Your code has been pushed to GitHub!" -ForegroundColor Green
Write-Host ""
Write-Host "📍 Repository: $GITHUB_URL" -ForegroundColor Cyan
Write-Host "🔗 View online: https://github.com/ranjith734735/day-to-day-task" -ForegroundColor Cyan
Write-Host ""
Write-Host "💡 Next steps:" -ForegroundColor Yellow
Write-Host "  • Go to https://github.com/ranjith734735/day-to-day-task" -ForegroundColor White
Write-Host "  • View your files in the 'src' and 'components' folders" -ForegroundColor White
Write-Host "  • Share the repository link with others" -ForegroundColor White
Write-Host ""
