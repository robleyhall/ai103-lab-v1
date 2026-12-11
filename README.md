# AI-103: Develop AI Apps and Agents on Azure — Hands-On Lab

Based on John Savill's AI-103 Study Cram Session

**Built with:** Qwen4-35B-A3B (ddalcu/Qwen4-35B-A3B-MLX-Serve-8bit) via MLX-Serve

## Overview

This lab provides hands-on experience with Azure AI services, Microsoft Foundry, and agent development for the AI-103 certification exam. You'll deploy real Azure resources, build AI applications, and practice the skills measured on the exam.

**Target Certification:** AI-103: Developing AI Apps and Agents on Azure  
**Based on:** John Savill's AI-103 Study Cram (YouTube)  
**Infrastructure as Code:** Terraform  
**Azure Region:** East US  
**Cost Level:** Moderate (production-like SKUs with optimization)  
**Subscription Type:** Visual Studio / MSDN

## What You'll Learn

- Deploy and configure Microsoft Foundry resources and projects
- Build generative AI applications using Foundry SDKs
- Implement RAG (Retrieval-Augmented Generation) pipelines
- Create and orchestrate AI agents with tool integration
- Implement computer vision solutions (image/video generation, multimodal understanding)
- Build text analysis solutions (entity extraction, sentiment, translation)
- Implement information extraction with Content Understanding
- Apply responsible AI principles and safety filters
- Monitor, evaluate, and secure AI systems

## Prerequisites

- Azure subscription (Visual Studio / MSDN)
- Azure CLI installed and configured
- Terraform v1.0+ installed
- Python 3.8+ with pip
- Basic knowledge of Python and REST APIs

## Quick Start

1. **Clone this repository**
   ```bash
   git clone <this-repo-url>
   cd ai103-lab
   ```

2. **Configure your Azure subscription**
   ```bash
   az login
   az account set --subscription "<your-subscription-id>"
   ```

3. **Deploy the foundation module**
   ```bash
   cd modules/00-foundation
   terraform init
   terraform plan
   terraform apply
   ```

4. **Follow the lab guide**
   Open `LAB-GUIDE.md` and work through each module sequentially.

## Lab Structure

- `LAB-GUIDE.md` — Comprehensive study guide with exercises
- `ARCHITECTURE.md` — Architecture diagrams and resource inventory
- `COST-ESTIMATE.md` — Cost breakdown and optimization tips
- `CLEANUP.md` — Teardown instructions
- `modules/` — Terraform modules for each lab section
- `scripts/` — Deployment and validation scripts
- `exercises/` — Hands-on exercise files
- `assets/` — Diagrams and reference materials

## Estimated Cost

- **Total lab cost:** ~$15-25 if deployed for 8 hours
- **Monthly cost if left running:** ~$150-200
- **Cost optimization:** Use `scripts/pause-resources.sh` between study sessions

## Estimated Time

- **Total lab duration:** 6-8 hours
- **Per module:** 30-60 minutes (deploy + explore + exercises)

## Official Microsoft Resources

- [AI-103 Study Guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/ai-103)
- [AI-103 Exam Registration](https://learn.microsoft.com/en-us/credentials/certifications/exams/ai-103/)
- [Practice Assessment](https://learn.microsoft.com/en-us/credentials/certifications/exams/ai-103/practice/assessment?assessment-type=practice)
- [Exam Sandbox](https://aka.ms/examdemo)
- [Microsoft Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)

## Source Video

**John Savill's AI-103 Study Cram**  
https://www.youtube.com/watch?v=WK2BvjOYTCQ

## License

This lab is provided for educational purposes. Azure resource costs are your responsibility.

---

**Ready to start?** Open `LAB-GUIDE.md` and begin with Module 00: Foundation Setup.