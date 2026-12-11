# AI-103 Lab — Exercise 00.1: Verify Resource Creation

## Objective
Confirm all foundation resources are deployed correctly.

## Difficulty
🟢 Beginner

## Method
Azure CLI

## Steps

1. **List all resources in the lab resource group:**
   ```bash
   az resource list --resource-group certlab-rg --output table
   ```

2. **Verify you see the following resources:**
   - Resource Group: `certlab-rg`
   - Key Vault: `certlab-kv-*`
   - Log Analytics: `certlab-la-*`

3. **Check resource tags:**
   ```bash
   az resource list --resource-group certlab-rg --query "[].tags" --output json
   ```

4. **Verify tags include:**
   - `Lab: AI103`
   - `Module: 00-foundation`
   - `CostCenter: CertStudy`

## Success Criteria
- All three resources visible in the resource group
- All resources have correct tags
- No errors in the output

## Troubleshooting

**If resources are missing:**
- Check Terraform output: `cd modules/00-foundation && terraform output`
- Verify deployment completed: `cd modules/00-foundation && terraform show`

**If tags are missing:**
- Check Terraform configuration in `modules/00-foundation/main.tf`
- Re-apply Terraform: `cd modules/00-foundation && terraform apply`

## Exam Relevance
This exercise reinforces understanding of Azure resource organization and tagging strategies, which is important for:
- Cost tracking and management
- Resource governance
- Operational efficiency

## Next Steps
Once you've verified resource creation, proceed to Exercise 00.2 to store a secret in Key Vault.