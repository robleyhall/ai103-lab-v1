# Support Guide

## Getting Help

The AI-103 Lab is a community-driven project. While we strive to provide comprehensive documentation and support, please understand that this is a volunteer effort.

## Before Asking for Help

1. **Check the documentation:**
   - [README.md](README.md) - Overview and learning objectives
   - [QUICK-START.md](QUICK-START.md) - Quick start guide
   - [LAB-GUIDE.md](LAB-GUIDE.md) - Complete study guide
   - [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Common issues and solutions
   - [DEPLOYMENT.md](DEPLOYMENT.md) - Deployment instructions
   - [EXAM-PREPARATION.md](EXAM-PREPARATION.md) - Exam preparation strategies

2. **Search existing issues:**
   - [GitHub Issues](https://github.com/YOUR-USERNAME/ai103-lab/issues)
   - Search for similar problems
   - Check if your issue has already been reported

3. **Review the troubleshooting guide:**
   - Check common error messages
   - Follow suggested solutions
   - Verify your environment setup

## How to Ask for Help

### GitHub Issues

For bugs, feature requests, and general questions:

1. **Use the issue template** when creating a new issue
2. **Provide detailed information:**
   - What you were trying to do
   - What happened instead
   - Error messages and logs
   - Your environment details
   - Steps to reproduce

3. **Be specific:**
   - Include exact error messages
   - Include relevant code snippets
   - Include configuration files (with secrets removed)
   - Include screenshots if helpful

### Example Issue

```markdown
## Issue Type
Bug report

## Description
Cannot deploy Module 01 (Foundry) - getting quota exceeded error

## Environment
- OS: macOS 14.0
- Azure CLI Version: 2.54.0
- Terraform Version: 1.6.0
- Python Version: 3.11.5

## Steps to Reproduce
1. Run `./scripts/deploy-module.sh 01-foundry`
2. Wait for deployment to complete
3. See error

## Expected Behavior
Module 01 should deploy successfully

## Actual Behavior
Deployment fails with quota exceeded error

## Error Messages
```
Error: Operation could not be completed because there is not enough quota available
```

## Additional Context
I'm using a free Azure subscription. I've checked my quota and it shows I have available quota for other resources.
```

## Support Channels

### Primary Support
- **GitHub Issues**: For bugs, feature requests, and technical questions
- **GitHub Discussions**: For general questions and community discussion
- **Documentation**: For self-service help

### Secondary Support
- **Microsoft Tech Community**: For Azure-specific questions
- **Stack Overflow**: For programming questions (tag: azure-cognitive-services)
- **Reddit r/Azure**: For Azure community support

### Official Microsoft Support
- **Azure Support**: For Azure subscription and billing issues
- **Microsoft Learn**: For learning resources and documentation
- **Azure Documentation**: For service-specific documentation

## Response Times

- **GitHub Issues**: Typically 1-2 weeks (volunteer effort)
- **GitHub Discussions**: Typically 1-3 days
- **Security Issues**: Typically 48 hours
- **Critical Bugs**: Typically 3-5 days

**Note**: This is a volunteer project. Response times may vary based on contributor availability.

## Common Issues and Solutions

### Deployment Issues

**Problem**: Terraform deployment fails
**Solution**: Check [TROUBLESHOOTING.md](TROUBLESHOOTING.md#deployment-issues)

**Problem**: Resource group already exists
**Solution**: Use existing resource group or delete and recreate

**Problem**: Insufficient quota
**Solution**: Request quota increase or use different region

### Authentication Issues

**Problem**: Not logged in to Azure
**Solution**: Run `az login` and set subscription

**Problem**: Invalid credentials
**Solution**: Clear cached credentials and re-authenticate

**Problem**: Insufficient permissions
**Solution**: Request appropriate role (Contributor or Owner)

### Exercise Issues

**Problem**: Exercise script fails
**Solution**: Make script executable with `chmod +x`

**Problem**: Environment variables not set
**Solution**: Set environment variables or use `.env` file

**Problem**: Python script fails
**Solution**: Install required packages with `pip3 install -r requirements.txt`

### Cost Issues

**Problem**: Unexpected charges
**Solution**: Check [COST-ESTIMATE.md](COST-ESTIMATE.md) and clean up resources

**Problem**: Budget exceeded
**Solution**: Delete resources or request budget increase

**Problem**: Free tier exhausted
**Solution**: Wait for quota reset or upgrade to paid tier

## Contributing to Support

You can help support the community by:

1. **Answering questions** in GitHub Issues and Discussions
2. **Improving documentation** when you find gaps
3. **Reporting bugs** you encounter
4. **Sharing your experience** and tips
5. **Contributing code** to fix issues

## Reporting Security Issues

**Do not report security vulnerabilities through public GitHub issues.**

Instead, please report them via email or through GitHub's private vulnerability reporting feature.

See [SECURITY.md](SECURITY.md) for details.

## Feature Requests

We welcome feature requests! To request a feature:

1. **Check existing issues** to avoid duplicates
2. **Create a new issue** with the "enhancement" label
3. **Describe the feature** in detail
4. **Explain the use case** and benefits
5. **Provide examples** if possible

## Feedback

We value your feedback! Please share:

- What's working well
- What needs improvement
- Any issues or bugs
- Suggestions for improvement

## Resources

### Official Microsoft Resources
- [AI-103 Exam Guide](https://learn.microsoft.com/en-us/credentials/certifications/azure-ai-engineer/)
- [Azure AI Foundry Documentation](https://learn.microsoft.com/en-us/azure/ai-foundry/)
- [Azure AI Services Documentation](https://learn.microsoft.com/en-us/azure/ai-services/)
- [Microsoft Learn](https://learn.microsoft.com/en-us/training/paths/)

### Community Resources
- [Microsoft Tech Community](https://techcommunity.microsoft.com/)
- [Reddit r/Azure](https://reddit.com/r/Azure)
- [Stack Overflow](https://stackoverflow.com/questions/tagged/azure-cognitive-services)
- [Azure Discord](https://discord.gg/azureai)

### Lab Resources
- [README.md](README.md) - Lab overview
- [QUICK-START.md](QUICK-START.md) - Quick start guide
- [LAB-GUIDE.md](LAB-GUIDE.md) - Complete study guide
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Troubleshooting guide
- [DEPLOYMENT.md](DEPLOYMENT.md) - Deployment guide
- [EXAM-PREPARATION.md](EXAM-PREPARATION.md) - Exam preparation

## Acknowledgments

Thank you to all contributors and community members who help support each other!

---

**Remember**: The AI-103 Lab is a volunteer effort. Please be patient and respectful when asking for help. Everyone is volunteering their time to help you succeed!
