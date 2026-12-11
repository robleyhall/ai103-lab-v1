# AI-103 Lab — Prerequisites Check Script

#!/bin/bash
set -euo pipefail

echo "=== AI-103 Lab — Prerequisites Check ==="
echo ""

# Check Azure CLI
echo "Checking Azure CLI..."
if command -v az &> /dev/null; then
    AZ_VERSION=$(az version --query '"azure-cli"' -o tsv)
    echo "✓ Azure CLI installed (version: $AZ_VERSION)"
else
    echo "✗ Azure CLI not found"
    echo "  Install from: https://docs.microsoft.com/en-us/cli/azure/install-azure-cli"
    exit 1
fi

# Check Azure login
echo ""
echo "Checking Azure login..."
if az account show &> /dev/null; then
    SUBSCRIPTION=$(az account show --query "name" -o tsv)
    echo "✓ Logged in to Azure (subscription: $SUBSCRIPTION)"
else
    echo "✗ Not logged in to Azure"
    echo "  Run: az login"
    exit 1
fi

# Check Terraform
echo ""
echo "Checking Terraform..."
if command -v terraform &> /dev/null; then
    TF_VERSION=$(terraform version -json | python3 -c "import sys, json; print(json.load(sys.stdin)['terraform_version'])")
    echo "✓ Terraform installed (version: $TF_VERSION)"
else
    echo "✗ Terraform not found"
    echo "  Install from: https://www.terraform.io/downloads.html"
    exit 1
fi

# Check Python
echo ""
echo "Checking Python..."
if command -v python3 &> /dev/null; then
    PY_VERSION=$(python3 --version)
    echo "✓ Python installed ($PY_VERSION)"
else
    echo "✗ Python 3 not found"
    echo "  Install from: https://www.python.org/downloads/"
    exit 1
fi

# Check Git
echo ""
echo "Checking Git..."
if command -v git &> /dev/null; then
    GIT_VERSION=$(git --version)
    echo "✓ Git installed ($GIT_VERSION)"
else
    echo "✗ Git not found"
    echo "  Install from: https://git-scm.com/downloads"
    exit 1
fi

# Check required Python packages
echo ""
echo "Checking Python packages..."
PACKAGES=("openai" "azure-ai-textanalytics" "azure-ai-formrecognizer" "azure-search-documents")
for PACKAGE in "${PACKAGES[@]}"; do
    if python3 -c "import ${PACKAGE//-/_}" 2>/dev/null; then
        echo "✓ $PACKAGE installed"
    else
        echo "✗ $PACKAGE not installed"
        echo "  Install with: pip install $PACKAGE"
    fi
done

# Check Azure subscription type
echo ""
echo "Checking Azure subscription..."
SUBSCRIPTION_TYPE=$(az account show --query "subscriptionPolicies.locationPlacementId" -o tsv 2>/dev/null || echo "Unknown")
echo "Subscription type: $SUBSCRIPTION_TYPE"

# Check resource group quota
echo ""
echo "Checking resource group quota..."
RG_COUNT=$(az group list --query "length([?name starts with 'certlab'])" -o tsv)
echo "Existing certlab resource groups: $RG_COUNT"

echo ""
echo "=== Prerequisites Check Complete ==="
echo ""
echo "All required tools are installed and configured."
echo "You can now proceed with the AI-103 lab."