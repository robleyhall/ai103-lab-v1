# AI-103 Lab Cleanup Guide

## Overview

This guide provides step-by-step instructions for tearing down the AI-103 lab resources. Follow these instructions to avoid unexpected charges.

## Before You Start

1. **Verify what's deployed:**
   ```bash
   az resource list --output table | grep certlab
   ```

2. **Check for running resources:**
   ```bash
   az monitor metrics list --resource <resource-id> --metric "Total Requests"
   ```

3. **Backup any important data:**
   - Export search indexes if needed
   - Download generated content
   - Save agent configurations

## Cleanup Methods

### Method 1: Module-by-Module Cleanup (Recommended)

This approach lets you clean up specific modules while keeping others running.

#### Clean Up Module 06 (Content Understanding)
```bash
cd modules/06-content-understanding
terraform destroy
```

#### Clean Up Module 05 (Text Analysis)
```bash
cd modules/05-text-analysis
terraform destroy
```

#### Clean Up Module 04 (Computer Vision)
```bash
cd modules/04-computer-vision
terraform destroy
```

#### Clean Up Module 03 (Agent Development)
```bash
cd modules/03-agent-development
terraform destroy
```

#### Clean Up Module 02 (RAG Pipeline)
```bash
cd modules/02-rag-pipeline
terraform destroy
```

#### Clean Up Module 01 (Foundry)
```bash
cd modules/01-foundry
terraform destroy
```

**Note:** Keep Module 00 (Foundation) running if you plan to continue studying. Destroy it only when completely finished with the lab.

### Method 2: Complete Cleanup (All Modules)

Use this when you're completely done with the lab.

#### Step 1: Destroy All Terraform Modules
```bash
# From the project root
for module in modules/*/; do
  echo "Destroying $module..."
  cd "$module"
  terraform destroy -auto-approve
  cd ../..
done
```

#### Step 2: Verify Resource Deletion
```bash
# Check for remaining resources
az resource list --output table | grep certlab

# Should return empty or only Foundation resources
```

#### Step 3: Delete Resource Group (Optional)
```bash
# Only if you want to remove everything including Foundation
az group delete --name certlab-rg --yes --no-wait
```

### Method 3: Azure Portal Cleanup

If Terraform state is lost or corrupted:

1. **Navigate to Resource Groups:**
   - Go to https://portal.azure.com
   - Search for "Resource groups"
   - Find all groups starting with `certlab-`

2. **Delete Each Resource Group:**
   - Click on the resource group
   - Click "Delete resource group"
   - Type the resource group name to confirm
   - Click "Delete"

3. **Verify Deletion:**
   - Check that all resources are removed
   - Verify no orphaned resources remain

## Post-Cleanup Verification

### Check for Residual Costs

1. **Cost Analysis:**
   - Go to Azure Portal > Cost Management + Billing
   - Check "Cost by resource" for the last 24 hours
   - Look for any unexpected charges

2. **Resource Inventory:**
   ```bash
   az resource list --output table
   ```
   Should show no `certlab-*` resources

3. **Key Vault Check:**
   ```bash
   az keyvault list --output table
   ```
   Verify lab key vaults are deleted

4. **Storage Account Check:**
   ```bash
   az storage account list --output table
   ```
   Verify lab storage accounts are deleted

### Common Residual Resources

Some resources may not be deleted immediately:

- **Soft-deleted Key Vaults:** Retained for 30 days (no cost)
- **Soft-deleted Blob Storage:** Retained for 30 days (minimal cost)
- **Log Analytics Workspaces:** May retain data for 30 days
- **Cognitive Services:** Usually deleted immediately

To permanently delete soft-deleted resources:
```bash
# Key Vault
az keyvault purge --name <vault-name> --location <location>

# Storage Account
az storage account delete --name <account-name> --resource-group <rg-name>
```

## Cost Verification

### Check Current Month's Costs

```bash
# Get current billing period costs
az consumption usage list \
  --start-date 2026-12-01 \
  --end-date 2026-12-31 \
  --output table
```

### Set Up Billing Alerts

Prevent future unexpected charges:

```bash
az monitor action-group create \
  --name "AI103-Lab-Alerts" \
  --resource-group "certlab-rg" \
  --short-name "LabAlerts"

az monitor smart-detector create \
  --name "AI103-Lab-Anomaly-Detection" \
  --resource-group "certlab-rg"
```

## Cleanup Checklist

Use this checklist to ensure complete cleanup:

- [ ] All Terraform modules destroyed
- [ ] Resource groups deleted (or Foundation kept if continuing)
- [ ] Key Vaults deleted or purged
- [ ] Storage accounts deleted
- [ ] Cognitive Services resources deleted
- [ ] AI Search indexes deleted
- [ ] Log Analytics workspaces deleted (or data retention verified)
- [ ] Cost Management shows no unexpected charges
- [ ] Resource inventory shows no `certlab-*` resources
- [ ] Billing alerts configured (optional)

## Troubleshooting

### Issue: Terraform destroy fails

**Solution:**
```bash
# Remove state and try again
terraform state list
terraform state rm <resource-address>
terraform destroy
```

### Issue: Resource group won't delete

**Solution:**
```bash
# Check for locks
az lock list --resource-group certlab-rg

# Delete locks
az lock delete --name <lock-name> --resource-group certlab-rg

# Try deletion again
az group delete --name certlab-rg --yes
```

### Issue: Resources still appearing in cost management

**Solution:**
- Cost data can lag by 24-48 hours
- Check "Cost by resource" for specific resource IDs
- Verify resources are actually deleted via Azure CLI
- Contact Azure support if charges persist after 72 hours

## Best Practices

1. **Clean up promptly** — Don't leave resources running unnecessarily
2. **Verify deletion** — Always check that resources are actually removed
3. **Monitor costs** — Check Cost Management daily during lab
4. **Use tags** — Tag all resources with `Lab=AI103` for easy identification
5. **Document what you keep** — If keeping Foundation module, note what's running

## Emergency Cleanup

If you need to clean up immediately (e.g., subscription limits, unexpected costs):

```bash
# Delete entire resource group (destroys everything)
az group delete --name certlab-rg --yes --no-wait

# Verify deletion started
az group list --output table | grep certlab
```

**Warning:** This deletes ALL resources in the resource group, including any data you may want to keep.

## Next Steps

After cleanup:
1. Review cost management for any unexpected charges
2. Document what you learned
3. Consider re-deploying specific modules for additional practice
4. Take the AI-103 practice assessment
5. Schedule your exam when ready

---

**Remember:** Azure resources incur costs until they're deleted. Always verify cleanup is complete.