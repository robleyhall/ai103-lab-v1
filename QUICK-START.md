# AI-103 Lab — Quick Start Guide

## Overview
This lab provides hands-on experience with Azure AI services for the AI-103 certification exam. It covers Foundry, RAG pipelines, agents, computer vision, text analysis, and content understanding.

## Prerequisites
- Azure subscription (Visual Studio/MSDN recommended)
- Azure CLI installed
- Terraform installed
- Python 3.8+ installed
- Basic knowledge of Azure portal and CLI

## Quick Start (5 minutes)

### 1. Install Required Tools
```bash
cd /workspace/projects/ai103-lab
./prerequisites/install-tools.sh
```

### 2. Verify Prerequisites
```bash
./prerequisites/check-prerequisites.sh
```

### 3. Log in to Azure
```bash
az login
az account set --subscription <your-subscription-id>
```

### 4. Deploy Foundation Module
```bash
./scripts/deploy-module.sh 00-foundation
```

### 5. Verify Deployment
```bash
az resource list --resource-group certlab-rg --output table
```

## Lab Structure

### Modules (Terraform Infrastructure)
- **00-foundation**: Resource group, Key Vault, Log Analytics
- **01-foundry**: Foundry resource, model deployments
- **02-rag-pipeline**: AI Search, blob storage
- **03-agent-development**: Agent service configuration
- **04-computer-vision**: Vision API, image generation
- **05-text-analysis**: Language, Translator, Speech services
- **06-content-understanding**: Document processing, OCR

### Exercises (Hands-on Practice)
Each module has corresponding exercises in the `exercises/` directory:
- `00-foundation-exercises.md`: Verify resource creation
- `01-foundry-exercises.md`: Access Foundry playground
- `02-rag-pipeline-exercises.md`: Upload documents for indexing
- `03-agent-development-exercises.md`: Create simple agent
- `04-computer-vision-exercises.md`: Generate image from text
- `05-text-analysis-exercises.md`: Extract entities from text
- `06-content-understanding-exercises.md`: Process document with OCR

### Documentation
- `README.md`: Lab overview and learning objectives
- `LAB-GUIDE.md`: Complete study guide with module descriptions
- `ARCHITECTURE.md`: System architecture and component relationships
- `COST-ESTIMATE.md`: Cost breakdown and optimization tips
- `CLEANUP.md`: Resource cleanup procedures

## Recommended Learning Path

### Day 1: Foundation (2-3 hours)
1. Complete prerequisites check
2. Deploy foundation module
3. Complete foundation exercises
4. Explore Azure portal resources

### Day 2: Foundry & Models (3-4 hours)
1. Deploy Foundry module
2. Complete Foundry exercises
3. Test playground with different models
4. Explore model capabilities

### Day 3: RAG & Agents (4-5 hours)
1. Deploy RAG pipeline module
2. Complete RAG exercises
3. Deploy agent development module
4. Complete agent exercises

### Day 4: Vision & Language (3-4 hours)
1. Deploy computer vision module
2. Complete vision exercises
3. Deploy text analysis module
4. Complete text analysis exercises

### Day 5: Content Understanding & Review (3-4 hours)
1. Deploy content understanding module
2. Complete content understanding exercises
3. Review all modules
4. Practice exam questions

## Cost Management

### Estimated Costs
- **8-hour lab session**: $15-25
- **Monthly (if left running)**: $150-200

### Cost Optimization
1. **Deploy modules as needed**: Don't deploy all modules at once
2. **Use free tiers**: Many services offer free tiers for testing
3. **Monitor usage**: Check Azure portal for usage and costs
4. **Clean up regularly**: Destroy resources when not in use

### Cleanup
```bash
# Destroy individual module
./scripts/destroy-module.sh <module-name>

# Destroy all modules
./scripts/destroy-all.sh
```

## Troubleshooting

### Common Issues

**Azure CLI not found**
```bash
# Install Azure CLI
./prerequisites/install-tools.sh
```

**Terraform not found**
```bash
# Install Terraform
./prerequisites/install-tools.sh
```

**Authentication errors**
```bash
# Log in to Azure
az login
az account set --subscription <subscription-id>
```

**Resource deployment fails**
```bash
# Check Terraform output
cd modules/<module-name>
terraform output

# Check Azure resources
az resource list --resource-group certlab-rg --output table
```

**Costs are too high**
```bash
# Check resource usage
az monitor metrics list --resource <resource-id>

# Clean up unused resources
./scripts/destroy-all.sh
```

## Getting Help

### Resources
- [AI-103 Exam Guide](https://learn.microsoft.com/en-us/credentials/certifications/azure-ai-engineer/)
- [Azure AI Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)
- [Azure AI Services Documentation](https://learn.microsoft.com/en-us/azure/ai-services/)

### Lab Support
- Check exercise troubleshooting sections
- Review Terraform outputs and logs
- Verify Azure resource status
- Check Azure portal for errors

## Next Steps

1. **Complete all exercises**: Work through each module systematically
2. **Practice with different scenarios**: Modify exercises to test your understanding
3. **Review exam objectives**: Map lab exercises to exam domains
4. **Take practice exams**: Use Microsoft Learn practice assessments
5. **Schedule your exam**: Book your AI-103 exam when ready

## Lab Completion Checklist

- [ ] Prerequisites installed and verified
- [ ] Foundation module deployed
- [ ] Foundry module deployed
- [ ] RAG pipeline module deployed
- [ ] Agent development module deployed
- [ ] Computer vision module deployed
- [ ] Text analysis module deployed
- [ ] Content understanding module deployed
- [ ] All exercises completed
- [ ] Resources cleaned up
- [ ] Practice exams completed
- [ ] AI-103 exam scheduled

## Feedback

If you find issues with the lab or have suggestions for improvement:
1. Document the issue
2. Note the exercise or module
3. Include error messages or unexpected behavior
4. Suggest improvements if possible

---

**Happy learning! Good luck with your AI-103 certification!**