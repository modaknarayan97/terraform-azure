#!/bin/bash

# ============================================================
# Terraform Azure - GitHub Repository Setup Script
# ============================================================
# This script initializes your local Git repository and 
# pushes it to GitHub
#
# Prerequisites:
# - Git must be installed (https://git-scm.com/download/linux)
# - GitHub repository must be created at:
#   https://github.com/modaknarayan97/terraform-azure-infra
#
# Run this script from your .terraform directory
# ============================================================

echo "============================================================"
echo "Terraform Azure - GitHub Repository Setup"
echo "============================================================"
echo ""

# Check if Git is installed
echo "[1/8] Checking if Git is installed..."
if ! command -v git &> /dev/null; then
    echo "✗ Git is not installed!"
    echo "Please download and install Git from https://git-scm.com/download/linux"
    exit 1
fi
GIT_VERSION=$(git --version)
echo "✓ Git is installed: $GIT_VERSION"
echo ""

# Configure Git (Global)
echo "[2/8] Configuring Git user settings..."
git config --global user.name "modaknarayan97"
git config --global user.email "modaknarayan97@gmail.com"
echo "✓ Git configured"
echo ""

# Initialize Git Repository
echo "[3/8] Initializing Git repository..."
git init
echo "✓ Git repository initialized"
echo ""

# Add all files
echo "[4/8] Adding files to staging area..."
git add .
echo "✓ Files added"
echo ""

# Show git status
echo "[5/8] Checking Git status..."
git status
echo ""

# Create initial commit
echo "[6/8] Creating initial commit..."
git commit -m "Initial commit: Terraform Azure multi-environment setup with GitHub Actions CI/CD pipeline

- Resource Group module
- Storage Account module
- Dev/Test/Prod environments
- GitHub Actions workflow with security tools (TFLint, TFSec, Trivy, Checkov, Infracost, Terratest)
- Complete documentation and setup guides"
echo "✓ Initial commit created"
echo ""

# Add remote origin
echo "[7/8] Adding GitHub remote..."
git remote add origin https://github.com/modaknarayan97/terraform-azure-infra.git
echo "✓ Remote origin added"
echo ""

# Verify remote
echo "Remote configuration:"
git remote -v
echo ""

# Rename branch to main (if needed)
echo "[8/8] Pushing to GitHub..."
CURRENT_BRANCH=$(git rev-parse --abbrev-ref HEAD)
if [ "$CURRENT_BRANCH" != "main" ]; then
    echo "Renaming branch to 'main'..."
    git branch -M main
fi

# Push to GitHub
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "============================================================"
    echo "✓ SUCCESS! Repository pushed to GitHub"
    echo "============================================================"
    echo ""
    echo "Your repository is now available at:"
    echo "  https://github.com/modaknarayan97/terraform-azure-infra"
    echo ""
    echo "Next steps:"
    echo "  1. Set up GitHub Secrets (AZURE_CREDENTIALS, etc.)"
    echo "  2. Enable GitHub Actions in the repository"
    echo "  3. Check the Actions tab to see the workflow run"
    echo ""
    echo "GitHub Secrets Setup Guide:"
    echo "  https://github.com/modaknarayan97/terraform-azure-infra/settings/secrets/actions"
    echo ""
else
    echo ""
    echo "============================================================"
    echo "✗ Error pushing to GitHub"
    echo "============================================================"
    echo ""
    echo "Troubleshooting steps:"
    echo "  1. Make sure the repository exists: https://github.com/modaknarayan97/terraform-azure-infra"
    echo "  2. Check your GitHub credentials"
    echo "  3. Try authenticating with: git credential approve"
    echo ""
fi

echo "Git log:"
git log --oneline

echo ""
echo "============================================================"
echo "Script completed!"
echo "============================================================"
