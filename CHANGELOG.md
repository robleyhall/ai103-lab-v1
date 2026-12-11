# AI-103 Lab — Changelog

All notable changes to the AI-103 Lab project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-10

### Added
- Initial release of AI-103 Lab
- Terraform modules for all AI-103 exam domains:
  - Module 00: Foundation (Resource Group, Key Vault, Log Analytics)
  - Module 01: Foundry (Azure AI Foundry resource, model deployments)
  - Module 02: RAG Pipeline (AI Search, blob storage)
  - Module 03: Agent Development (agent service configuration)
  - Module 04: Computer Vision (Vision API, image generation)
  - Module 05: Text Analysis (Language, Translator, Speech services)
  - Module 06: Content Understanding (document processing, OCR)
- Hands-on exercises for each module:
  - Exercise 00.1: Verify resource creation
  - Exercise 01.1: Access Foundry playground
  - Exercise 02.1: Upload documents to blob storage
  - Exercise 03.1: Create simple agent
  - Exercise 04.1: Generate image from text
  - Exercise 05.1: Extract entities from text
  - Exercise 06.1: Process document with OCR
- Deployment and cleanup scripts:
  - `deploy-module.sh`: Deploy individual modules
  - `destroy-module.sh`: Destroy individual modules
  - `deploy-all.sh`: Deploy all modules
  - `destroy-all.sh`: Destroy all modules
- Comprehensive documentation:
  - `README.md`: Lab overview and learning objectives
  - `LAB-GUIDE.md`: Complete study guide with module descriptions
  - `ARCHITECTURE.md`: System architecture and component relationships
  - `COST-ESTIMATE.md`: Cost breakdown and optimization tips
  - `CLEANUP.md`: Resource cleanup procedures
  - `QUICK-START.md`: Quick start guide for new users
  - `DEPLOYMENT.md`: Detailed deployment instructions
  - `EXAM-PREPARATION.md`: Exam preparation strategies
  - `TROUBLESHOOTING.md`: Common issues and solutions
- Prerequisites check and installation scripts:
  - `check-prerequisites.sh`: Verify all required tools are installed
  - `install-tools.sh`: Install required tools (Azure CLI, Terraform, Python packages)
- Sample data files for exercises:
  - `test-document.txt`: Sample document for RAG testing
  - `sample-text.txt`: Sample text for entity extraction
- Configuration files:
  - `.gitignore`: Git ignore rules
  - `requirements.txt`: Python dependencies
  - `.env.example`: Environment variables template
- Cost management guidance:
  - Estimated costs for 8-hour lab session ($15-25)
  - Monthly cost estimate if left running ($150-200)
  - Cost optimization strategies
  - Free tier information

### Features
- Modular architecture: Deploy only the modules you need
- Cost-conscious: All resources use smallest viable SKUs
- Easy cleanup: Simple scripts to destroy resources
- Comprehensive exercises: Hands-on practice for each exam domain
- Real-world scenarios: Exercises based on common AI use cases
- Exam-focused: Mapped to AI-103 exam objectives
- Well-documented: Extensive guides and troubleshooting

### Documentation
- 10 comprehensive markdown documents
- Step-by-step exercises with success criteria
- Troubleshooting guide with common issues
- Exam preparation strategies
- Cost management guidance
- Deployment and cleanup procedures

### Infrastructure
- 7 Terraform modules
- 28 total files
- 3,611 lines of code and documentation
- All resources tagged for easy identification
- All resources easily destroyable

## [Unreleased]

### Planned
- Additional exercises for advanced scenarios
- Jupyter notebooks for interactive learning
- Video tutorials for key concepts
- Integration with Azure DevOps for CI/CD
- Automated testing for exercises
- More sample data files
- Additional language support
- Performance optimization guides
- Security best practices guide
- Cost optimization case studies

### Known Issues
- None currently known

### Deprecated
- None

### Removed
- None

### Fixed
- None

### Security
- All secrets stored in Key Vault
- No hardcoded credentials
- Environment variables for configuration
- .gitignore excludes sensitive files

## Version History

- **1.0.0** (2026-12-10): Initial release
  - Complete lab infrastructure
  - All modules and exercises
  - Comprehensive documentation
  - Deployment and cleanup scripts

## Contributing

This is a learning lab for the AI-103 certification. If you find issues or have suggestions:

1. Document the issue or suggestion
2. Note the module or exercise affected
3. Include error messages or unexpected behavior
4. Suggest improvements if possible

## License

This lab is provided for educational purposes as part of AI-103 certification preparation.

## Acknowledgments

- Based on the AI-103 exam objectives from Microsoft
- Inspired by the need for hands-on AI learning labs
- Built with Azure AI services and Terraform
- Designed for cost-conscious learning

## Support

For issues and questions:
1. Check the `TROUBLESHOOTING.md` guide
2. Review exercise documentation
3. Check Azure portal for resource status
4. Consult Microsoft documentation

## Resources

- [AI-103 Exam Guide](https://learn.microsoft.com/en-us/credentials/certifications/azure-ai-engineer/)
- [Azure AI Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)
- [Azure AI Services Documentation](https://learn.microsoft.com/en-us/azure/ai-services/)
- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

---

**Happy learning! Good luck with your AI-103 certification!**
