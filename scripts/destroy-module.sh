#!/bin/bash
set -euo pipefail

# AI-103 Lab — Destroy Module Script
# Usage: ./destroy-module.sh <module-name>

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

echo "=== Destroying Module: $MODULE_NAME ==="
echo "Module path: $MODULE_PATH"
echo ""

cd "$MODULE_PATH"

# Confirm destruction
read -p "Are you sure you want to destroy this module? (yes/no): " CONFIRM
if [ "$CONFIRM" != "yes" ]; then
    echo "Destruction cancelled"
    exit 0
fi

# Destroy resources
echo ""
echo "Destroying resources..."
terraform destroy

echo ""
echo "=== Destruction Complete ==="
echo "Module: $MODULE_NAME"