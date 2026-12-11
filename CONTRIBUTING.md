# Contributing to AI-103 Lab

Thank you for your interest in contributing to the AI-103 Lab! This document provides guidelines and information for contributors.

## Table of Contents
1. [Code of Conduct](#code-of-conduct)
2. [How Can I Contribute?](#how-can-i-contribute)
3. [Getting Started](#getting-started)
4. [Contribution Guidelines](#contribution-guidelines)
5. [Pull Request Process](#pull-request-process)
6. [Style Guidelines](#style-guidelines)
7. [Testing Guidelines](#testing-guidelines)
8. [Documentation Guidelines](#documentation-guidelines)

## Code of Conduct

### Our Pledge
We are committed to providing a welcoming and inspiring community for all. We expect contributors to:

- Be respectful and inclusive
- Accept constructive criticism gracefully
- Focus on what is best for the community
- Show empathy towards other community members

### Our Standards
Examples of behavior that contributes to creating a positive environment:

- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

Examples of unacceptable behavior:

- The use of sexualized language or imagery
- Trolling, insulting/derogatory comments, and personal or political attacks
- Public or private harassment
- Publishing others' private information without explicit permission
- Other conduct which could reasonably be considered inappropriate

## How Can I Contribute?

### Reporting Bugs
Before creating bug reports, please check the existing issues to avoid duplicates.

When you create a bug report, include the following information:

- **Use a clear and descriptive title**
- **Provide a detailed description of the problem**
- **List the steps to reproduce the behavior**
- **Describe the expected behavior**
- **Provide error messages and logs**
- **Include your environment details** (OS, Azure CLI version, Terraform version, Python version)
- **Add screenshots if applicable**

### Suggesting Enhancements
Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, include:

- **Use a clear and descriptive title**
- **Provide a detailed description of the suggested enhancement**
- **Explain why this enhancement would be useful**
- **List any similar features in other projects**
- **Provide examples of how it would work**

### Your First Code Contribution
Unsure where to begin? You can start by looking through these issues:

- `good-first-issue`: Issues that don't require extensive context
- `help-wanted`: Issues that need help from the community
- `documentation`: Issues related to documentation improvements
- `exercises`: Issues related to lab exercises

### Pull Requests
Pull requests are welcome! Please follow the pull request process outlined below.

## Getting Started

### Prerequisites
Before contributing, ensure you have:

- Azure subscription (for testing)
- Azure CLI installed
- Terraform installed
- Python 3.8+ installed
- Git installed
- Text editor or IDE

### Setting Up Development Environment

1. **Fork the repository**
   ```bash
   # Click the "Fork" button on GitHub
   ```

2. **Clone your fork**
   ```bash
   git clone https://github.com/YOUR-USERNAME/ai103-lab.git
   cd ai103-lab
   ```

3. **Add upstream remote**
   ```bash
   git remote add upstream https://github.com/ORIGINAL-OWNER/ai103-lab.git
   ```

4. **Create a branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

5. **Install dependencies**
   ```bash
   pip3 install -r requirements.txt
   ```

## Contribution Guidelines

### What We're Looking For

**High Priority:**
- Bug fixes
- Documentation improvements
- Exercise enhancements
- Additional exercises
- Troubleshooting improvements
- Cost optimization improvements

**Medium Priority:**
- New modules
- Advanced exercises
- Video tutorials
- Jupyter notebooks
- Automated testing
- CI/CD integration

**Low Priority:**
- Minor style improvements
- Additional sample data
- Performance optimizations

### What We're Not Looking For

- Changes that break existing functionality
- Code that doesn't follow style guidelines
- Changes without tests
- Changes without documentation
- Features that don't align with lab goals

## Pull Request Process

### Before Submitting

1. **Update your fork**
   ```bash
   git fetch upstream
   git checkout master
   git merge upstream/master
   ```

2. **Create a new branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Write clear, concise code
   - Add tests if applicable
   - Update documentation
   - Follow style guidelines

4. **Test your changes**
   ```bash
   # Test Terraform
   cd modules/<module-name>
   terraform validate
   terraform plan

   # Test scripts
   ./scripts/<script-name>.sh

   # Test exercises
   # Follow exercise instructions
   ```

5. **Commit your changes**
   ```bash
   git add .
   git commit -m "Add feature: brief description"
   ```

6. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **Create Pull Request**
   - Go to GitHub
   - Click "New Pull Request"
   - Select your branch
   - Fill in the pull request template
   - Submit

### Pull Request Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Documentation update
- [ ] Exercise enhancement
- [ ] Other (please describe)

## Testing
Describe the tests you ran

## Checklist
- [ ] Code follows style guidelines
- [ ] Tests pass
- [ ] Documentation updated
- [ ] No breaking changes
- [ ] Commit messages are clear

## Related Issues
Fixes #(issue number)
```

### Review Process

1. **Automated checks** run automatically
2. **Maintainer review** within 1-2 weeks
3. **Feedback provided** if changes needed
4. **Approval and merge** once approved

## Style Guidelines

### Terraform Style

```hcl
# Use 2 spaces for indentation
resource "azurerm_resource_group" "example" {
  name     = "example-rg"
  location = "East US"
  
  tags = {
    Environment = "lab"
    Project     = "ai103"
  }
}

# Use descriptive names
resource "azurerm_cognitive_account" "foundry" {
  name                = "certlab-foundry-${random_string.suffix.result}"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  kind                = "AIServices"
  sku_name            = "S0"
}
```

### Shell Script Style

```bash
#!/bin/bash
set -euo pipefail

# Use descriptive variable names
MODULE_NAME="${1:-}"

# Add comments for complex logic
# Validate input
if [ -z "$MODULE_NAME" ]; then
    echo "Usage: $0 <module-name>"
    exit 1
fi

# Use functions for reusable code
deploy_module() {
    local module_name="$1"
    echo "Deploying module: $module_name"
}
```

### Python Style

```python
#!/usr/bin/env python3
"""Module description."""

import os
import sys
from typing import List, Optional

# Use PEP 8 style guide
# Use descriptive variable names
# Add docstrings
# Add type hints where helpful

def main() -> None:
    """Main entry point."""
    pass

if __name__ == "__main__":
    main()
```

### Markdown Style

```markdown
# Use clear, descriptive headings

## Use subheadings for organization

### Use lists for multiple items

- Use bullet points for unordered lists
- Use numbers for ordered lists

**Use bold for emphasis**
*Use italics for subtle emphasis*

`Use code formatting for inline code`

```python
# Use code blocks for code
def example():
    pass
```

> Use blockquotes for important notes

---

Use horizontal rules to separate sections
```

## Testing Guidelines

### Terraform Testing

```bash
# Validate syntax
terraform validate

# Check formatting
terraform fmt -check

# Plan deployment
terraform plan

# Test deployment (in sandbox)
terraform apply --auto-approve

# Test cleanup
terraform destroy --auto-approve
```

### Script Testing

```bash
# Test with shellcheck
shellcheck scripts/<script-name>.sh

# Test execution
./scripts/<script-name>.sh

# Test error handling
./scripts/<script-name>.sh invalid-input
```

### Exercise Testing

1. **Follow exercise instructions exactly**
2. **Verify success criteria**
3. **Test error scenarios**
4. **Document any issues**

### Documentation Testing

1. **Check all links**
2. **Verify code examples**
3. **Test instructions**
4. **Check formatting**

## Documentation Guidelines

### Writing Style

- Use clear, concise language
- Write for beginners
- Use active voice
- Use present tense
- Define technical terms
- Provide examples
- Include screenshots when helpful

### Structure

```markdown
# Title

## Overview
Brief description of the topic

## Prerequisites
What users need before starting

## Steps
Numbered steps with clear instructions

## Verification
How to verify success

## Troubleshooting
Common issues and solutions

## Next Steps
What to do after completing
```

### Code Examples

- Always include complete, runnable examples
- Test all code examples
- Add comments explaining complex code
- Use consistent formatting
- Include expected output

### Screenshots

- Use clear, high-quality screenshots
- Annotate important areas
- Use consistent styling
- Optimize file size
- Use descriptive filenames

## Community

### Getting Help

- Check existing documentation
- Search existing issues
- Ask in discussions
- Join community chat

### Staying Updated

- Watch the repository
- Star the repository
- Follow releases
- Join discussions

### Recognition

Contributors will be recognized in:
- README.md contributors section
- CHANGELOG.md
- Release notes
- Special thanks section

## License

By contributing, you agree that your contributions will be licensed under the MIT License.

## Questions?

If you have questions about contributing:

1. Check this guide
2. Search existing issues
3. Ask in discussions
4. Contact maintainers

Thank you for contributing to AI-103 Lab!
