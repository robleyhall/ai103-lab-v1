# AI-103 Lab — Install Tools Script

#!/bin/bash
set -euo pipefail

echo "=== AI-103 Lab — Install Required Tools ==="
echo ""

# Detect OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    OS="macos"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    OS="linux"
else
    OS="unknown"
fi

echo "Detected OS: $OS"
echo ""

# Install Azure CLI
echo "Installing Azure CLI..."
if command -v az &> /dev/null; then
    echo "✓ Azure CLI already installed"
else
    if [[ "$OS" == "macos" ]]; then
        echo "Installing Azure CLI via Homebrew..."
        if command -v brew &> /dev/null; then
            brew install azure-cli
        else
            echo "✗ Homebrew not found. Install from: https://brew.sh"
            exit 1
        fi
    elif [[ "$OS" == "linux" ]]; then
        echo "Installing Azure CLI..."
        curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
    else
        echo "✗ Unsupported OS. Install Azure CLI manually from:"
        echo "  https://docs.microsoft.com/en-us/cli/azure/install-azure-cli"
        exit 1
    fi
fi

# Install Terraform
echo ""
echo "Installing Terraform..."
if command -v terraform &> /dev/null; then
    echo "✓ Terraform already installed"
else
    if [[ "$OS" == "macos" ]]; then
        echo "Installing Terraform via Homebrew..."
        if command -v brew &> /dev/null; then
            brew tap hashicorp/tap
            brew install hashicorp/tap/terraform
        else
            echo "✗ Homebrew not found. Install from: https://brew.sh"
            exit 1
        fi
    elif [[ "$OS" == "linux" ]]; then
        echo "Installing Terraform..."
        wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
        echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
        sudo apt update && sudo apt install terraform
    else
        echo "✗ Unsupported OS. Install Terraform manually from:"
        echo "  https://www.terraform.io/downloads.html"
        exit 1
    fi
fi

# Install Python packages
echo ""
echo "Installing Python packages..."
PACKAGES=("openai" "azure-ai-textanalytics" "azure-ai-formrecognizer" "azure-search-documents" "azure-cognitiveservices-speech")
for PACKAGE in "${PACKAGES[@]}"; do
    echo "Installing $PACKAGE..."
    pip3 install "$PACKAGE"
done

# Verify installations
echo ""
echo "Verifying installations..."
echo ""

if command -v az &> /dev/null; then
    echo "✓ Azure CLI: $(az version --query '"azure-cli"' -o tsv)"
else
    echo "✗ Azure CLI: NOT INSTALLED"
fi

if command -v terraform &> /dev/null; then
    echo "✓ Terraform: $(terraform version -json | python3 -c "import sys, json; print(json.load(sys.stdin)['terraform_version'])")"
else
    echo "✗ Terraform: NOT INSTALLED"
fi

if command -v python3 &> /dev/null; then
    echo "✓ Python: $(python3 --version)"
else
    echo "✗ Python: NOT INSTALLED"
fi

echo ""
echo "=== Installation Complete ==="
echo ""
echo "Next steps:"
echo "1. Log in to Azure: az login"
echo "2. Set your subscription: az account set --subscription <subscription-id>"
echo "3. Run prerequisites check: ./prerequisites/check-prerequisites.sh"