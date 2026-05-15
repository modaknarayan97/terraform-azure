# ============================================================
# Terraform Azure - GitHub Repository Setup Script
# ============================================================
# This script initializes your local Git repository and 
# pushes it to GitHub
#
# Prerequisites:
# - Git must be installed (https://git-scm.com/download/win)
# - GitHub repository must be created at:
#   https://github.com/modaknarayan97/terraform-azure-infra
#
# Run this script from your .terraform directory
# ============================================================

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Terraform Azure - GitHub Repository Setup" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
Write-Host "[1/8] Checking if Git is installed..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git is not installed!" -ForegroundColor Red
    Write-Host "Please download and install Git from https://git-scm.com/download/win" -ForegroundColor Yellow
    Exit 1
}

Write-Host ""

# Configure Git (Global)
Write-Host "[2/8] Configuring Git user settings..." -ForegroundColor Yellow
git config --global user.name "modaknarayan97"
git config --global user.email "modaknarayan97@gmail.com"
Write-Host "✓ Git configured" -ForegroundColor Green
Write-Host ""

# Initialize Git Repository
Write-Host "[3/8] Initializing Git repository..." -ForegroundColor Yellow
git init
Write-Host "✓ Git repository initialized" -ForegroundColor Green
Write-Host ""

# Add all files
Write-Host "[4/8] Adding files to staging area..." -ForegroundColor Yellow
git add .
Write-Host "✓ Files added" -ForegroundColor Green
Write-Host ""

# Show git status
Write-Host "[5/8] Checking Git status..." -ForegroundColor Yellow
git status
Write-Host ""

# Create initial commit
Write-Host "[6/8] Creating initial commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Terraform Azure multi-environment setup with GitHub Actions CI/CD pipeline`n`n- Resource Group module`n- Storage Account module`n- Dev/Test/Prod environments`n- GitHub Actions workflow with security tools (TFLint, TFSec, Trivy, Checkov, Infracost, Terratest)`n- Complete documentation and setup guides"
Write-Host "✓ Initial commit created" -ForegroundColor Green
Write-Host ""

# Add remote origin
Write-Host "[7/8] Adding GitHub remote..." -ForegroundColor Yellow
git remote add origin https://github.com/modaknarayan97/terraform-azure-infra.git
Write-Host "✓ Remote origin added" -ForegroundColor Green
Write-Host ""

# Verify remote
Write-Host "Remote configuration:" -ForegroundColor Cyan
git remote -v
Write-Host ""

# Rename branch to main (if needed)
Write-Host "[8/8] Pushing to GitHub..." -ForegroundColor Yellow
$currentBranch = git rev-parse --abbrev-ref HEAD
if ($currentBranch -ne "main") {
    Write-Host "Renaming branch to 'main'..." -ForegroundColor Yellow
    git branch -M main
}

# Push to GitHub
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host "✓ SUCCESS! Repository pushed to GitHub" -ForegroundColor Green
    Write-Host "============================================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Your repository is now available at:" -ForegroundColor Cyan
    Write-Host "  https://github.com/modaknarayan97/terraform-azure-infra" -ForegroundColor White
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "  1. Set up GitHub Secrets (AZURE_CREDENTIALS, etc.)" -ForegroundColor White
    Write-Host "  2. Enable GitHub Actions in the repository" -ForegroundColor White
    Write-Host "  3. Check the Actions tab to see the workflow run" -ForegroundColor White
    Write-Host ""
    Write-Host "GitHub Secrets Setup Guide:" -ForegroundColor Cyan
    Write-Host "  https://github.com/modaknarayan97/terraform-azure-infra/settings/secrets/actions" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "============================================================" -ForegroundColor Red
    Write-Host "✗ Error pushing to GitHub" -ForegroundColor Red
    Write-Host "============================================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Troubleshooting steps:" -ForegroundColor Yellow
    Write-Host "  1. Make sure the repository exists: https://github.com/modaknarayan97/terraform-azure-infra" -ForegroundColor White
    Write-Host "  2. Check your GitHub credentials" -ForegroundColor White
    Write-Host "  3. Try authenticating with: git credential approve" -ForegroundColor White
    Write-Host ""
}

Write-Host "Git log:" -ForegroundColor Cyan
git log --oneline

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Script completed!" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
