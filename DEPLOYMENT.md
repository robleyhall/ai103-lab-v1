# AI-103 Lab — Deployment Guide

## Overview
This guide covers deploying the AI-103 lab infrastructure using Terraform.

## Prerequisites
Before deploying, ensure you have:
- Azure CLI installed and logged in
- Terraform installed
- Appropriate Azure permissions (Contributor role on subscription)
- Sufficient quota for resource deployment

## Deployment Methods

### Method 1: Deploy Individual Modules (Recommended)

Deploy modules one at a time to manage costs and verify each component:

```bash
# Deploy foundation first
./scripts/deploy-module.sh 00-foundation

# Deploy Foundry
./scripts/deploy-module.sh 01-foundry

# Deploy RAG pipeline
./scripts/deploy-module.sh 02-rag-pipeline

# Continue with other modules as needed
./scripts/deploy-module.sh 03-agent-development
./scripts/deploy-module.sh 04-computer-vision
./scripts/deploy-module.sh 05-text-analysis
./scripts/deploy-module.sh 06-content-understanding
```

### Method 2: Deploy All Modules

Deploy all modules at once (not recommended for cost management):

```bash
./scripts/deploy-all.sh
```

## Deployment Process

Each module deployment follows these steps:

1. **Initialize Terraform**
   ```bash
   cd modules/<module-name>
   terraform init
   ```

2. **Review the plan**
   ```bash
   terraform plan -out=tfplan
   ```

3. **Confirm deployment**
   - Review the plan output
   - Verify resource names and locations
   - Check estimated costs

4. **Apply the deployment**
   ```bash
   terraform apply tfplan
   ```

5. **Verify deployment**
   ```bash
   terraform output
   az resource list --resource-group certlab-rg --output table
   ```

## Module Dependencies

Modules have dependencies that must be deployed in order:

```
00-foundation (required by all other modules)
    ↓
01-foundry (required by 02, 03, 04, 05, 06)
    ↓
02-rag-pipeline (independent)
03-agent-development (independent)
04-computer-vision (independent)
05-text-analysis (independent)
06-content-understanding (independent)
```

## Deployment Verification

### Check Resource Creation

```bash
# List all resources in the lab resource group
az resource list --resource-group certlab-rg --output table

# Check specific resource
az cognitiveservices account list --resource-group certlab-rg --output table

# Verify tags
az resource list --resource-group certlab-rg --query "[].tags" --output json
```

### Check Terraform State

```bash
# View current state
cd modules/<module-name>
terraform show

# View outputs
terraform output

# Check for drift
terraform plan
```

### Check Azure Portal

1. Navigate to [Azure Portal](https://portal.azure.com)
2. Go to Resource groups
3. Find `certlab-rg`
4. Verify all expected resources are present

## Troubleshooting

### Common Deployment Issues

**Error: Resource group already exists**
```bash
# Solution: Use existing resource group or choose different name
# Edit modules/00-foundation/main.tf and change resource group name
```

**Error: Insufficient quota**
```bash
# Solution: Request quota increase or use different region
az vm list-usage --location eastus --output table
```

**Error: Resource provider not registered**
```bash
# Solution: Register required providers
az provider register --namespace Microsoft.CognitiveServices
az provider register --namespace Microsoft.KeyVault
az provider register --namespace Microsoft.OperationalInsights
```

**Error: Terraform state lock**
```bash
# Solution: Remove stale lock (if using local state)
rm modules/<module-name>/.terraform.tfstate.lock.info
```

**Error: Authentication failed**
```bash
# Solution: Re-authenticate
az login
az account set --subscription <subscription-id>
```

### Deployment Failures

If a module fails to deploy:

1. **Check the error message**
   ```bash
   cd modules/<module-name>
   terraform apply 2>&1 | tee deployment-error.log
   ```

2. **Verify prerequisites**
   ```bash
   ./prerequisites/check-prerequisites.sh
   ```

3. **Check Azure resource limits**
   ```bash
   az vm list-usage --location eastus --output table
   ```

4. **Review Terraform configuration**
   ```bash
   cd modules/<module-name>
   terraform validate
   terraform plan
   ```

5. **Try deploying with verbose output**
   ```bash
   terraform apply -var="log_level=debug"
   ```

## Cost Management During Deployment

### Monitor Costs

```bash
# Check current spending
az consumption usage list --output table

# Check resource costs
az monitor metrics list --resource <resource-id>
```

### Optimize Costs

1. **Deploy only needed modules**
   - Don't deploy all modules if you only need specific services
   - Deploy modules as you work through exercises

2. **Use appropriate SKUs**
   - Start with basic/free tiers where available
   - Upgrade only when needed

3. **Clean up regularly**
   ```bash
   # Destroy unused modules
   ./scripts/destroy-module.sh <module-name>
   ```

4. **Set up budget alerts**
   ```bash
   # Create budget in Azure Portal
   # Set alerts for unexpected spending
   ```

## Post-Deployment

### Verify All Resources

```bash
# List all lab resources
az resource list --resource-group certlab-rg --output table

# Check resource health
az resource list --resource-group certlab-rg --query "[].properties.provisioningState" --output table
```

### Document Endpoints

```bash
# Get Foundry endpoint
az cognitiveservices account show --name <foundry-name> --resource-group certlab-rg --query "properties.endpoint" -o tsv

# Get AI Search endpoint
az search service show --name <search-name> --resource-group certlab-rg --query "endpoint" -o tsv

# Get storage account
az storage account list --resource-group certlab-rg --query "[0].name" -o tsv
```

### Test Connectivity

```bash
# Test Foundry endpoint
curl -H "api-key: <key>" <foundry-endpoint>/openai/deployments/gpt-4/chat/completions

# Test AI Search
curl -H "api-key: <key>" <search-endpoint>/indexes

# Test storage account
az storage blob list --account-name <storage-name> --container-name documents
```

## Cleanup

When you're done with the lab:

```bash
# Destroy individual modules (reverse order)
./scripts/destroy-module.sh 06-content-understanding
./scripts/destroy-module.sh 05-text-analysis
./scripts/destroy-module.sh 04-computer-vision
./scripts/destroy-module.sh 03-agent-development
./scripts/destroy-module.sh 02-rag-pipeline
./scripts/destroy-module.sh 01-foundry
./scripts/destroy-module.sh 00-foundation

# Or destroy all at once
./scripts/destroy-all.sh
```

## Best Practices

1. **Deploy incrementally**: Start with foundation, then add modules as needed
2. **Monitor costs**: Check Azure portal regularly for unexpected charges
3. **Use tags**: All resources are tagged for easy identification and cleanup
4. **Document changes**: Keep notes of any customizations
5. **Clean up promptly**: Destroy resources when not in use to avoid charges
6. **Test thoroughly**: Verify each module works before moving to the next

## Support

If you encounter issues:
1. Check the troubleshooting section above
2. Review Terraform outputs and logs
3. Verify Azure resource status
4. Check Azure portal for errors
5. Review exercise documentation

---

**Happy deploying!**
