#!/bin/bash
set -euo pipefail

# AI-103 Lab — Deploy Module Script
# Usage: ./deploy-module.sh <module-name>

MODULE_NAME="${1:-}"

if [ -z "$MODULE_NAME" ]; then
    echo "Error: Module name required"
    echo "Usage: $0 <module-name>"
    echo "Available modules:"
    ls -1 modules/
    exit 1
fi

MODULE_PATH="modules/$MODULE_NAME"

if [ ! -d "$MODULE_PATH" ]; then
    echo "Error: Module '$MODULE_NAME' not found"
    echo "Available modules:"
    ls -1 modules/
    exit 1
fi

echo "=== Deploying Module: $MODULE_NAME ==="
echo "Module path: $MODULE_PATH"
echo ""

cd "$MODULE_PATH"

# Initialize Terraform
echo "Initializing Terraform..."
terraform init

# Plan deployment
echo ""
echo "Planning deployment..."
terraform plan -out=tfplan

# Confirm deployment
read -p "Apply this plan? (yes/no): " CONFIRM
if [ "$CONFIRM" != "yes" ]; then
    echo "Deployment cancelled"
    exit 0
fi

# Apply deployment
echo ""
echo "Applying deployment..."
terraform apply tfplan

echo ""
echo "=== Deployment Complete ==="
echo "Module: $MODULE_NAME"
echo "Outputs:"
terraform output