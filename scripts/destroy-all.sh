#!/bin/bash
set -euo pipefail

# AI-103 Lab — Destroy All Modules Script
# Usage: ./destroy-all.sh

echo "=== AI-103 Lab — Destroy All Modules ==="
echo ""
echo "WARNING: This will destroy ALL lab resources!"
echo ""

MODULES=(
    "06-content-understanding"
    "05-text-analysis"
    "04-computer-vision"
    "03-agent-development"
    "02-rag-pipeline"
    "01-foundry"
    "00-foundation"
)

read -p "Are you sure you want to destroy all modules? (yes/no): " CONFIRM
if [ "$CONFIRM" != "yes" ]; then
    echo "Destruction cancelled"
    exit 0
fi

for MODULE in "${MODULES[@]}"; do
    echo ""
    echo "=== Destroying: $MODULE ==="
    ./scripts/destroy-module.sh "$MODULE"
done

echo ""
echo "=== All Modules Destroyed ==="
echo ""
echo "Verifying cleanup..."
az resource list --output table | grep certlab || echo "No certlab resources found (cleanup complete)"