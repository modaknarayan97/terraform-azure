# Azure CI/CD Pipeline Setup Guide

## 📋 Overview

This project includes professional CI/CD pipelines for Terraform infrastructure automation:

- **GitHub Actions**: `.github/workflows/terraform-ci-cd.yml`
- **Azure DevOps**: `azure-pipelines.yml`

Both pipelines provide:
- ✅ Terraform validation & formatting
- ✅ Security scanning (TFLint, Trivy)
- ✅ Multi-environment support (dev, prod)
- ✅ Manual approval gates
- ✅ Automated deployment notifications

---

## 🔐 Required Secrets Setup

### GitHub Actions Secrets

Add these secrets to your GitHub repository (Settings → Secrets → Actions):

```
AZURE_SUBSCRIPTION_ID        # Your Azure subscription ID
AZURE_TENANT_ID             # Your Azure tenant ID
AZURE_CREDENTIALS           # JSON output from: az ad sp create-for-rbac --role Contributor --scopes /subscriptions/{subscriptionId}
SLACK_WEBHOOK               # Optional: For deployment notifications
```

**Create Azure Service Principal:**
```bash
az ad sp create-for-rbac --name "terraform-ci" --role Contributor --scopes /subscriptions/{subscriptionId}
```

Copy the JSON output and add as `AZURE_CREDENTIALS` secret.

### Azure DevOps Pipeline Variables

In Azure DevOps, create these variables in your Pipeline:

```
tf-resource-group           # Resource group for Terraform state
tf-storage-account          # Storage account for Terraform state
approval-users              # Email addresses for approvals
slack-webhook-url           # Optional: Slack webhook for notifications
```

**Create Service Connection:**
1. Project Settings → Service Connections
2. Create "Azure Resource Manager" connection
3. Name it: `Azure-Service-Connection`
4. Grant appropriate permissions

---

## 📁 Directory Structure

```
.
├── .github/
│   └── workflows/
│       └── terraform-ci-cd.yml      # GitHub Actions workflow
├── azure-pipelines.yml               # Azure DevOps pipeline
├── main.tf                           # Terraform configuration
├── variable.tf                       # Terraform variables
└── PIPELINE-SETUP.md                # This file
```

---

## 🚀 Pipeline Workflows

### GitHub Actions Flow

**On Pull Request:**
1. Validate Terraform configuration
2. Run security scans (TFLint, Trivy)
3. Generate Terraform plan
4. Display results in PR

**On Push to Main:**
1. Validate & Security Scan
2. Generate plan
3. Auto-apply to production

**On Push to Develop:**
1. Validate & Security Scan
2. Generate plan for dev environment

### Azure DevOps Flow

**Stages:**
1. **Validate** - Format check, validation, security scanning
2. **Plan** - Generate Terraform plan for review
3. **Review** - Manual approval (production only)
4. **Apply** - Apply configuration to environment
5. **PostDeploy** - Notifications and documentation

---

## 🔄 Triggering Pipelines

### GitHub Actions

Automatically triggered on:
- Push to `main` or `develop` branches (when .tf files change)
- Pull requests to `main` or `develop`
- Manual trigger via `workflow_dispatch`

**Manual Trigger:**
```
Actions → Terraform CI/CD Pipeline → Run workflow
```

### Azure DevOps

Automatically triggered on:
- Push to `main` or `develop` branches (when .tf files change)
- Pull requests to `main` or `develop`

---

## 📊 Environment Configuration

### Dev Environment
- Triggered on: `develop` branch push
- Auto-apply: Yes (no approval needed)
- Variable: `TF_VAR_environment=dev`

### Production Environment
- Triggered on: `main` branch push
- Auto-apply: No (requires manual approval)
- Variable: `TF_VAR_environment=prod`

---

## 🔍 Monitoring & Logs

### GitHub Actions
- **View Logs**: Repository → Actions → Select workflow run
- **Download Artifacts**: Terraform plan available in each run
- **Notifications**: Email on failure (configurable)

### Azure DevOps
- **View Logs**: Pipelines → Select run
- **Download Artifacts**: Terraform plan and deployment logs
- **Notifications**: Email alerts (configurable in project settings)

---

## 🛡️ Security Best Practices

✅ **Implemented:**
- Service principal authentication (not personal credentials)
- Short-lived Azure session tokens
- Secret management (stored in vault)
- TFLint for infrastructure validation
- Trivy for vulnerability scanning
- Manual approval for production
- Audit logs for all deployments

**Additional Recommendations:**
- Enable branch protection rules
- Require pull request reviews
- Use managed identities where possible
- Rotate service principal credentials regularly
- Enable Azure Policy for compliance

---

## 🐛 Troubleshooting

### "Authentication failed"
- Verify `AZURE_CREDENTIALS` secret is correctly formatted
- Check service principal still has required permissions
- Re-run `az ad sp create-for-rbac` if needed

### "Terraform init fails"
- Verify storage account exists and is accessible
- Check resource group name is correct
- Ensure service principal has storage account access

### "Plan shows no changes"
- Verify `.tf` files are in the correct path
- Check terraform variables are properly configured
- Ensure Azure resources exist in target subscription

### "Approval timeout"
- GitHub Actions: 24-hour timeout before auto-reject
- Azure DevOps: Check approval user has permissions

---

## 📝 Next Steps

1. **Configure Secrets**:
   - Add Azure credentials to GitHub/Azure DevOps
   - Test authentication

2. **Setup State Storage**:
   - Create storage account for Terraform state
   - Create blob container named `tfstate`

3. **Configure Variables**:
   - Update environment-specific `.tfvars` files
   - Add any custom variables needed

4. **Test Pipeline**:
   - Create a test branch
   - Make a small change to .tf files
   - Verify plan generation works

5. **Promote to Production**:
   - Merge to main after successful validation
   - Verify approval process works
   - Monitor deployment

---

## 📚 Additional Resources

- [Terraform Azure Provider Docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [GitHub Actions Workflow Syntax](https://docs.github.com/en/actions/using-workflows/workflow-syntax-for-github-actions)
- [Azure DevOps Pipeline YAML Syntax](https://docs.microsoft.com/en-us/azure/devops/pipelines/yaml-schema)
- [TFLint Rules](https://github.com/terraform-linters/tflint/tree/main/docs/rules)

---

## 📞 Support

For issues or questions:
1. Check the troubleshooting section above
2. Review pipeline logs in GitHub Actions or Azure DevOps
3. Verify all secrets and variables are configured
4. Check Azure permissions and resource accessibility

---

**Last Updated**: May 15, 2026  
**Author**: Narayan Modak | Sr. Azure DevOps Engineer
