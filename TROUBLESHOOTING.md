# AI-103 Lab — Troubleshooting Guide

## Overview
This guide helps you resolve common issues encountered when working with the AI-103 lab.

## Table of Contents
1. [Prerequisites Issues](#prerequisites-issues)
2. [Deployment Issues](#deployment-issues)
3. [Authentication Issues](#authentication-issues)
4. [Resource Issues](#resource-issues)
5. [Exercise Issues](#exercise-issues)
6. [Cost Issues](#cost-issues)
7. [Cleanup Issues](#cleanup-issues)

## Prerequisites Issues

### Azure CLI Not Found

**Symptom:**
```
az: command not found
```

**Solution:**
```bash
# Install Azure CLI
./prerequisites/install-tools.sh

# Or install manually
# macOS
brew install azure-cli

# Linux
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# Windows
# Download from https://docs.microsoft.com/en-us/cli/azure/install-azure-cli-windows
```

**Verification:**
```bash
az version
```

### Terraform Not Found

**Symptom:**
```
terraform: command not found
```

**Solution:**
```bash
# Install Terraform
./prerequisites/install-tools.sh

# Or install manually
# macOS
brew tap hashicorp/tap
brew install hashicorp/tap/terraform

# Linux
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt update && sudo apt install terraform

# Windows
# Download from https://www.terraform.io/downloads.html
```

**Verification:**
```bash
terraform version
```

### Python Packages Not Found

**Symptom:**
```
ModuleNotFoundError: No module named 'openai'
```

**Solution:**
```bash
# Install required packages
pip3 install openai azure-ai-textanalytics azure-ai-formrecognizer azure-search-documents azure-cognitiveservices-speech

# Or use requirements file
pip3 install -r requirements.txt
```

**Verification:**
```bash
python3 -c "import openai; print('OpenAI SDK installed')"
```

## Deployment Issues

### Resource Group Already Exists

**Symptom:**
```
Error: A resource with the ID "/subscriptions/.../resourceGroups/certlab-rg" already exists
```

**Solution:**
```bash
# Option 1: Use existing resource group
# Edit modules/00-foundation/main.tf and change resource group name

# Option 2: Delete existing resource group (if safe)
az group delete --name certlab-rg --yes

# Option 3: Use different name
# Edit modules/00-foundation/main.tf and change resource group name
```

### Insufficient Quota

**Symptom:**
```
Error: Operation could not be completed because there is not enough quota available
```

**Solution:**
```bash
# Check current usage
az vm list-usage --location eastus --output table

# Request quota increase
# Go to Azure Portal > Help + support > New support request
# Select "Quota increase" and specify the resources needed

# Or use different region
# Edit modules/00-foundation/main.tf and change location
```

### Resource Provider Not Registered

**Symptom:**
```
Error: The subscription does not have registration for resource provider 'Microsoft.CognitiveServices'
```

**Solution:**
```bash
# Register required providers
az provider register --namespace Microsoft.CognitiveServices
az provider register --namespace Microsoft.KeyVault
az provider register --namespace Microsoft.OperationalInsights
az provider register --namespace Microsoft.Storage
az provider register --namespace Microsoft.Search

# Wait for registration to complete
az provider show --namespace Microsoft.CognitiveServices --query "registrationState"
```

### Terraform State Lock

**Symptom:**
```
Error: Error acquiring the state lock
```

**Solution:**
```bash
# Remove stale lock (if using local state)
rm modules/<module-name>/.terraform.tfstate.lock.info

# Or force unlock
terraform force-unlock <lock-id>
```

### Deployment Timeout

**Symptom:**
```
Error: Request timed out
```

**Solution:**
```bash
# Increase timeout
export ARM_CLIENT_TIMEOUT=3600

# Or deploy with longer timeout
terraform apply -timeout=30m

# Check resource status
az resource list --resource-group certlab-rg --output table
```

## Authentication Issues

### Not Logged In

**Symptom:**
```
Error: Please run 'az login' to setup account
```

**Solution:**
```bash
# Log in to Azure
az login

# Set subscription
az account set --subscription <subscription-id>

# Verify login
az account show
```

### Invalid Credentials

**Symptom:**
```
Error: AADSTS70002: The provided value for the input parameter 'client_id' is not valid
```

**Solution:**
```bash
# Clear cached credentials
az logout
az login

# Or use different authentication method
az login --use-device-code
az login --service-principal --username <app-id> --password <password> --tenant <tenant-id>
```

### Insufficient Permissions

**Symptom:**
```
Error: Authorization failed for action 'Microsoft.Resources/write'
```

**Solution:**
```bash
# Check your role assignments
az role assignment list --assignee <your-email> --output table

# Request appropriate role (Contributor or Owner)
# Go to Azure Portal > Subscription > Access control (IAM)
# Click "Add role assignment" and assign "Contributor" role
```

### API Key Not Working

**Symptom:**
```
Error: 401 Unauthorized
```

**Solution:**
```bash
# Retrieve API key
az cognitiveservices account keys list --name <resource-name> --resource-group certlab-rg

# Verify key is correct
echo $API_KEY

# Check key is being used correctly
curl -H "api-key: $API_KEY" <endpoint>
```

## Resource Issues

### Resource Not Found

**Symptom:**
```
Error: Resource not found
```

**Solution:**
```bash
# List all resources
az resource list --resource-group certlab-rg --output table

# Check specific resource
az cognitiveservices account show --name <resource-name> --resource-group certlab-rg

# Verify resource exists in Azure Portal
# Go to Resource groups > certlab-rg
```

### Resource Deployment Failed

**Symptom:**
```
Error: The resource is not in a valid state
```

**Solution:**
```bash
# Check resource status
az resource list --resource-group certlab-rg --query "[].properties.provisioningState" --output table

# Delete failed resource
az resource delete --ids <resource-id>

# Redeploy
cd modules/<module-name>
terraform apply
```

### Resource Quota Exceeded

**Symptom:**
```
Error: Quota exceeded for resource
```

**Solution:**
```bash
# Check quota usage
az vm list-usage --location eastus --output table

# Delete unused resources
az resource delete --ids <resource-id>

# Request quota increase
# Go to Azure Portal > Help + support > New support request
```

## Exercise Issues

### Exercise Script Fails

**Symptom:**
```
Permission denied
```

**Solution:**
```bash
# Make script executable
chmod +x scripts/<script-name>.sh

# Or run with bash
bash scripts/<script-name>.sh
```

### Environment Variables Not Set

**Symptom:**
```
Error: Environment variable not found
```

**Solution:**
```bash
# Set environment variables
export FOUNDRY_ENDPOINT="<endpoint>"
export FOUNDRY_KEY="<key>"

# Or use .env file
echo "FOUNDRY_ENDPOINT=<endpoint>" > .env
echo "FOUNDRY_KEY=<key>" >> .env
source .env
```

### Python Script Fails

**Symptom:**
```
SyntaxError or ImportError
```

**Solution:**
```bash
# Check Python version
python3 --version

# Install missing packages
pip3 install -r requirements.txt

# Check script syntax
python3 -m py_compile <script-name>.py

# Run with verbose output
python3 -v <script-name>.py
```

### API Call Fails

**Symptom:**
```
Error: 400 Bad Request or 429 Too Many Requests
```

**Solution:**
```bash
# Check API endpoint
echo $FOUNDRY_ENDPOINT

# Verify request format
# Check API documentation for correct format

# Check rate limits
# Wait and retry if rate limited

# Check API quota
az monitor metrics list --resource <resource-id>
```

## Cost Issues

### Unexpected Charges

**Symptom:**
```
Higher than expected Azure bill
```

**Solution:**
```bash
# Check current spending
az consumption usage list --output table

# Check resource costs
az monitor metrics list --resource <resource-id>

# Identify expensive resources
az resource list --resource-group certlab-rg --output table

# Delete unused resources
./scripts/destroy-module.sh <module-name>
```

### Budget Exceeded

**Symptom:**
```
Error: Budget exceeded
```

**Solution:**
```bash
# Check budget status
# Go to Azure Portal > Cost management + billing > Budgets

# Delete resources to reduce costs
./scripts/destroy-all.sh

# Request budget increase
# Go to Azure Portal > Cost management + billing > Budgets
```

### Free Tier Exhausted

**Symptom:**
```
Error: Free tier quota exceeded
```

**Solution:**
```bash
# Check free tier usage
# Go to Azure Portal > Cognitive Services > Usage + quotas

# Wait for quota reset (usually monthly)

# Upgrade to paid tier
# Go to Azure Portal > Resource > Settings > Pricing tier
```

## Cleanup Issues

### Resources Not Deleted

**Symptom:**
```
Resources still exist after destroy
```

**Solution:**
```bash
# Check Terraform state
cd modules/<module-name>
terraform show

# Force destroy
terraform destroy -force

# Delete resources manually
az resource delete --ids <resource-id>

# Delete resource group
az group delete --name certlab-rg --yes
```

### Deletion Failed

**Symptom:**
```
Error: Cannot delete resource because it is in use
```

**Solution:**
```bash
# Check dependencies
az resource show --ids <resource-id> --query "dependencies"

# Delete dependent resources first
az resource delete --ids <dependent-resource-id>

# Then delete main resource
az resource delete --ids <resource-id>
```

### Resource Lock Prevents Deletion

**Symptom:**
```
Error: Cannot delete resource because it is locked
```

**Solution:**
```bash
# Check locks
az lock list --resource-group certlab-rg --output table

# Delete lock
az lock delete --name <lock-name> --resource-group certlab-rg

# Then delete resource
az resource delete --ids <resource-id>
```

## Getting Help

### Check Logs

```bash
# Terraform logs
cd modules/<module-name>
terraform apply 2>&1 | tee deployment.log

# Azure CLI logs
az <command> --debug

# Python logs
python3 <script>.py 2>&1 | tee execution.log
```

### Verify Configuration

```bash
# Check Terraform configuration
cd modules/<module-name>
terraform validate
terraform plan

# Check Azure configuration
az account show
az provider list --output table

# Check resource configuration
az resource show --ids <resource-id>
```

### Contact Support

If you can't resolve an issue:

1. **Check documentation:**
   - [Azure AI Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)
   - [Azure AI Services Documentation](https://learn.microsoft.com/en-us/azure/ai-services/)
   - [Terraform Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

2. **Search for errors:**
   - Google the error message
   - Check Stack Overflow
   - Search GitHub issues

3. **Ask for help:**
   - Microsoft Tech Community
   - Reddit r/Azure
   - Discord servers
   - Stack Overflow

4. **Create support request:**
   - Go to Azure Portal > Help + support > New support request
   - Select issue type and severity
   - Provide detailed information

## Common Error Messages

### "ResourceProviderNotRegistered"
**Solution:** Register the resource provider
```bash
az provider register --namespace <provider-namespace>
```

### "SubscriptionDisabled"
**Solution:** Enable your subscription or use a different one
```bash
az account list --output table
az account set --subscription <subscription-id>
```

### "InvalidAuthenticationToken"
**Solution:** Re-authenticate
```bash
az logout
az login
```

### "QuotaExceeded"
**Solution:** Request quota increase or delete unused resources
```bash
az vm list-usage --location eastus --output table
```

### "ResourceNotFound"
**Solution:** Verify resource exists and you have correct name
```bash
az resource list --resource-group certlab-rg --output table
```

### "AuthorizationFailed"
**Solution:** Check your role assignments and permissions
```bash
az role assignment list --assignee <your-email> --output table
```

---

**If you're still stuck, don't give up! Most issues can be resolved with patience and systematic troubleshooting.**
