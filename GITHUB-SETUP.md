# GitHub Repository Setup Guide

## Prerequisites

### 1. Install Git

**Windows:**
- Download from: https://git-scm.com/download/win
- Run the installer with default options
- Restart your terminal/PowerShell after installation

**Mac:**
```bash
brew install git
```

**Linux:**
```bash
sudo apt-get install git
```

### 2. Create GitHub Repository

Before running the script, create an empty repository on GitHub:

1. Go to **https://github.com/new**
2. Enter these details:
   - **Repository name:** `terraform-azure-infra`
   - **Description:** `Azure Infrastructure with Terraform - Multi-environment setup`
   - **Visibility:** Public
3. **DO NOT** check "Initialize this repository with"
4. Click **Create repository**

## Running the Setup Script

### Windows (PowerShell)

1. Open **PowerShell** as Administrator
2. Navigate to your terraform directory:
   ```powershell
   cd C:\Users\modak\.terraform
   ```
3. Run the setup script:
   ```powershell
   .\setup-github-repo.ps1
   ```

If you get an execution policy error, run:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Then run the script again.

### Mac/Linux (Bash)

1. Open Terminal
2. Navigate to your terraform directory:
   ```bash
   cd ~/.terraform
   ```
3. Make the script executable:
   ```bash
   chmod +x setup-github-repo.sh
   ```
4. Run the setup script:
   ```bash
   ./setup-github-repo.sh
   ```

## What the Script Does

✓ Configures Git with your name and email  
✓ Initializes a local Git repository  
✓ Adds all files  
✓ Creates an initial commit  
✓ Adds the GitHub remote  
✓ Pushes everything to GitHub  
✓ Displays the final repository URL  

## After Running the Script

### 1. Verify Your Repository

Check that your code is on GitHub:
- Go to: https://github.com/modaknarayan97/terraform-azure-infra
- You should see all your files and folders

### 2. Set Up GitHub Secrets

Add required secrets for the GitHub Actions pipeline:

Go to: **Settings → Secrets and variables → Actions**

Add these secrets:

**AZURE_CREDENTIALS** (Required)
```json
{
  "clientId": "your-client-id",
  "clientSecret": "your-client-secret",
  "subscriptionId": "your-subscription-id",
  "tenantId": "your-tenant-id"
}
```

To create Azure service principal:
```bash
az ad sp create-for-rbac --name "github-terraform-sp" \
  --role Contributor \
  --scopes /subscriptions/{YOUR_SUBSCRIPTION_ID}
```

**INFRACOST_API_KEY** (Optional)
- Get from: https://dashboard.infracost.io

**SLACK_WEBHOOK** (Optional)
- Get from your Slack App configuration

### 3. Enable GitHub Actions

1. Go to your repository
2. Click **Actions** tab
3. GitHub Actions are already enabled

### 4. Watch Your First Workflow Run

1. Make a commit or push
2. Go to **Actions** tab
3. Your workflow will run automatically with:
   - Terraform validation
   - TFLint code quality checks
   - TFSec security scanning
   - Trivy vulnerability scanning
   - Checkov compliance checks
   - Terratest infrastructure tests
   - Cost estimation
   - And more!

## Future Commits

After the initial setup, you can make updates with:

```powershell
# Windows PowerShell
cd C:\Users\modak\.terraform
git add .
git commit -m "Your commit message"
git push origin main
```

```bash
# Mac/Linux
cd ~/.terraform
git add .
git commit -m "Your commit message"
git push origin main
```

## Troubleshooting

### Error: "Git is not installed"
- Make sure Git is installed and added to PATH
- Restart your terminal after installing Git

### Error: "Repository not found"
- Verify the repository exists at: https://github.com/modaknarayan97/terraform-azure-infra
- Check your GitHub credentials

### Error: "fatal: could not read Username"
- GitHub will prompt for authentication
- Use a Personal Access Token instead of password
- Generate at: https://github.com/settings/tokens
- Required scopes: `repo` and `workflow`

### Error: "fatal: remote origin already exists"
- The repository was already initialized
- Run: `git remote remove origin` then try again

## Success!

Once everything is set up, you'll have:
✓ Code on GitHub
✓ Automated testing and security scanning
✓ Cost estimation for Azure resources
✓ Infrastructure tests with Terratest
✓ Slack notifications on pipeline status
✓ Complete audit trail of all changes

Happy coding! 🚀
