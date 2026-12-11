# Versioning Policy

This document describes the versioning policy for the AI-103 Lab.

## Semantic Versioning

The AI-103 Lab uses [Semantic Versioning](https://semver.org/) (SemVer) in the format `MAJOR.MINOR.PATCH`.

### Version Format

```
MAJOR.MINOR.PATCH
```

- **MAJOR**: Incompatible changes with previous versions
- **MINOR**: New functionality in a backward-compatible manner
- **PATCH**: Backward-compatible bug fixes

### Version Examples

- `1.0.0` - Initial release
- `1.0.1` - Bug fix release
- `1.1.0` - New feature release (backward-compatible)
- `2.0.0` - Major release (breaking changes)

## Version Numbers

### MAJOR Version

Increment the MAJOR version when:

- Making incompatible API changes
- Removing deprecated features
- Changing infrastructure requirements significantly
- Restructuring the lab architecture
- Changing deployment methods incompatibly
- Removing or significantly changing modules

**Examples:**
- Changing from Terraform to Bicep (incompatible)
- Removing a module entirely
- Changing resource naming conventions
- Requiring different Azure services

### MINOR Version

Increment the MINOR version when:

- Adding new functionality in a backward-compatible manner
- Adding new modules
- Adding new exercises
- Adding new documentation
- Enhancing existing features (backward-compatible)
- Adding new scripts or tools

**Examples:**
- Adding Module 07 (new module)
- Adding new exercises to existing modules
- Adding new documentation
- Enhancing deployment scripts
- Adding new sample data

### PATCH Version

Increment the PATCH version when:

- Making backward-compatible bug fixes
- Fixing documentation errors
- Fixing typos or formatting issues
- Updating dependencies (backward-compatible)
- Performance improvements
- Security patches

**Examples:**
- Fixing a bug in a deployment script
- Fixing documentation errors
- Updating dependency versions
- Fixing typos in exercises
- Improving error messages

## Release Types

### Alpha Releases

- **Format**: `MAJOR.MINOR.PATCH-alpha.N`
- **Purpose**: Early testing, incomplete features
- **Stability**: Unstable, may have breaking changes
- **Usage**: Testing and feedback only

### Beta Releases

- **Format**: `MAJOR.MINOR.PATCH-beta.N`
- **Purpose**: Feature-complete, testing phase
- **Stability**: Mostly stable, may have bugs
- **Usage**: Testing and feedback, not for production

### Release Candidates

- **Format**: `MAJOR.MINOR.PATCH-rc.N`
- **Purpose**: Final testing before release
- **Stability**: Stable, feature-complete
- **Usage**: Final testing, feedback on release

### Stable Releases

- **Format**: `MAJOR.MINOR.PATCH`
- **Purpose**: Production-ready releases
- **Stability**: Stable, tested, documented
- **Usage**: Production use, recommended for users

## Version History

### Version 1.0.0 (Current)

**Release Date**: December 10, 2026

**Status**: Stable

**Changes**:
- Initial release
- 7 Terraform modules (00-06)
- Hands-on exercises for each module
- Comprehensive documentation
- Deployment and cleanup scripts
- Prerequisites check and installation scripts
- Sample data files
- Cost management guidance
- Troubleshooting guide
- Exam preparation guide

## Deprecation Policy

### Deprecation Process

1. **Mark as deprecated**: Add deprecation warnings to code and documentation
2. **Maintain backward compatibility**: Keep deprecated features working
3. **Provide migration path**: Document how to migrate away from deprecated features
4. **Remove in next major version**: Remove deprecated features in next MAJOR version

### Deprecation Timeline

- **Deprecation announced**: MINOR or PATCH release
- **Deprecation period**: At least one MINOR release
- **Removal**: Next MAJOR release

### Deprecation Warnings

Deprecated features will include:

```python
import warnings

warnings.warn(
    "This feature is deprecated and will be removed in version 2.0.0. "
    "Please migrate to the new feature.",
    DeprecationWarning,
    stacklevel=2
)
```

## Breaking Changes

### What Constitutes a Breaking Change

- Removing a module
- Changing resource naming conventions
- Changing deployment methods incompatibly
- Changing API signatures
- Removing configuration options
- Changing default values incompatibly
- Requiring different Azure services
- Changing infrastructure requirements

### Breaking Change Process

1. **Document the change**: Clearly document what changes and why
2. **Provide migration guide**: Document how to migrate
3. **Deprecate first**: Mark as deprecated before removing
4. **Increment MAJOR version**: Increment MAJOR version for breaking changes
5. **Update documentation**: Update all documentation to reflect changes

### Migration Guides

For each breaking change, provide:

- **What changed**: Description of the change
- **Why it changed**: Rationale for the change
- **How to migrate**: Step-by-step migration instructions
- **Examples**: Before and after examples
- **Timeline**: When the change will occur

## Pre-release Versions

### Alpha Versions

- **Purpose**: Early testing, incomplete features
- **Stability**: Unstable, may have breaking changes
- **Usage**: Testing and feedback only
- **Version Format**: `MAJOR.MINOR.PATCH-alpha.N`

### Beta Versions

- **Purpose**: Feature-complete, testing phase
- **Stability**: Mostly stable, may have bugs
- **Usage**: Testing and feedback, not for production
- **Version Format**: `MAJOR.MINOR.PATCH-beta.N`

### Release Candidates

- **Purpose**: Final testing before release
- **Stability**: Stable, feature-complete
- **Usage**: Final testing, feedback on release
- **Version Format**: `MAJOR.MINOR.PATCH-rc.N`

## Version Support

### Supported Versions

- **Current version**: Full support, active development
- **Previous major version**: Security fixes only
- **Older versions**: No support

### Support Timeline

- **Current version**: Full support until next major release
- **Previous major version**: Security fixes for 6 months after next major release
- **Older versions**: No support

### Long Term Support (LTS)

We do not currently provide LTS versions. All versions are supported until the next major release.

## Version Compatibility

### Terraform Version Compatibility

- **Minimum Terraform version**: 1.0.0
- **Recommended Terraform version**: 1.6.0 or later
- **Tested Terraform versions**: 1.0.0, 1.6.0

### Azure CLI Version Compatibility

- **Minimum Azure CLI version**: 2.0.0
- **Recommended Azure CLI version**: 2.54.0 or later
- **Tested Azure CLI versions**: 2.0.0, 2.54.0

### Python Version Compatibility

- **Minimum Python version**: 3.8
- **Recommended Python version**: 3.11 or later
- **Tested Python versions**: 3.8, 3.9, 3.10, 3.11

## Version Numbering Examples

### Example 1: Adding a New Module

```
Current version: 1.0.0
Change: Add Module 07 (new module)
New version: 1.1.0
Reason: New functionality, backward-compatible
```

### Example 2: Fixing a Bug

```
Current version: 1.0.0
Change: Fix bug in deployment script
New version: 1.0.1
Reason: Bug fix, backward-compatible
```

### Example 3: Breaking Change

```
Current version: 1.0.0
Change: Change resource naming convention
New version: 2.0.0
Reason: Breaking change, incompatible with previous versions
```

### Example 4: Documentation Update

```
Current version: 1.0.0
Change: Fix typos in documentation
New version: 1.0.1
Reason: Documentation fix, backward-compatible
```

## Version Tags

### Git Tags

We use Git tags to mark releases:

```bash
# Create a tag for a release
git tag -a v1.0.0 -m "Release version 1.0.0"

# Push the tag
git push origin v1.0.0
```

### Tag Format

- **Format**: `vMAJOR.MINOR.PATCH`
- **Examples**: `v1.0.0`, `v1.1.0`, `v2.0.0`

## Release Process

### Pre-release Checklist

- [ ] All tests pass
- [ ] Documentation is updated
- [ ] CHANGELOG.md is updated
- [ ] Version numbers are updated
- [ ] Breaking changes are documented
- [ ] Migration guides are provided
- [ ] Release notes are prepared

### Release Steps

1. **Update version numbers** in all relevant files
2. **Update CHANGELOG.md** with release notes
3. **Create Git tag** for the release
4. **Push changes** to repository
5. **Create GitHub release** with release notes
6. **Announce release** to community

### Post-release Checklist

- [ ] Verify release is available
- [ ] Test installation from release
- [ ] Monitor for issues
- [ ] Respond to feedback
- [ ] Plan next release

## Version Communication

### Release Announcements

- **GitHub Releases**: Official release announcements
- **CHANGELOG.md**: Detailed change history
- **README.md**: Updated version information
- **Documentation**: Updated version references

### Version Support Communication

- **Deprecation notices**: In CHANGELOG.md and documentation
- **Breaking changes**: In CHANGELOG.md and migration guides
- **End of support**: In CHANGELOG.md and documentation

## Questions?

If you have questions about versioning:

1. **Check this document** for policy details
2. **Search existing issues** for similar questions
3. **Create a new issue** with the "question" label
4. **Contact maintainers** for clarification

## References

- [Semantic Versioning](https://semver.org/)
- [Keep a Changelog](https://keepachangelog.com/)
- [Git Tags](https://git-scm.com/book/en/v2/Git-Basics-Tagging)
- [GitHub Releases](https://docs.github.com/en/repositories/releasing-projects-on-github)

---

**Last updated**: December 10, 2026
