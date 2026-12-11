#!/bin/bash
set -euo pipefail

# AI-103 Lab — Deploy All Modules Script
# Usage: ./deploy-all.sh

echo "=== AI-103 Lab — Deploy All Modules ==="
echo ""

MODULES=(
    "00-foundation"
    "01-foundry"
    "02-rag-pipeline"
    "03-agent-development"
    "04-computer-vision"
    "05-text-analysis"
    "06-content-understanding"
)

for MODULE in "${MODULES[@]}"; do
    echo ""
    echo "=== Deploying: $MODULE ==="
    ./scripts/deploy-module.sh "$MODULE"
done

echo ""
echo "=== All Modules Deployed ==="
echo ""
echo "Deployed modules:"
for MODULE in "${MODULES[@]}"; do
    echo "  - $MODULE"
done