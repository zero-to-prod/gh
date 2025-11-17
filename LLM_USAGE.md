# GitHub CLI (gh) Docker Wrapper - LLM Usage Guide

This guide helps LLMs and AI assistants interact with GitHub CLI (gh) wrapped in Docker.

## Quick Reference

**Docker Image**: `zero-to-prod/gh`
**Repository**: `zero-to-prod/gh`
**Base Command**: `docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh`

## Prerequisites

Before suggesting gh commands:
1. Docker is installed and running
2. User is in a git repository (for repo-specific commands)
3. User has authenticated with GitHub

## Command Patterns

### Standard Command
```bash
docker run --rm \
  -v ~/.config/gh:/root/.config/gh \
  -v $(pwd):/workspace \
  -w /workspace \
  zero-to-prod/gh [COMMAND] [OPTIONS]
```

### Interactive Commands (auth, prompts)
```bash
docker run -it --rm \
  -v ~/.config/gh:/root/.config/gh \
  zero-to-prod/gh auth login
```

### Recommended Alias
```bash
alias gh='docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh'
```

## Common Operations

### Authentication
```bash
# First-time setup
docker run -it --rm -v ~/.config/gh:/root/.config/gh zero-to-prod/gh auth login

# Check status
docker run --rm -v ~/.config/gh:/root/.config/gh zero-to-prod/gh auth status
```

### Repository Operations
```bash
# List repos
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh repo list

# View current repo
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh repo view

# Clone a repo
docker run --rm -v $(pwd):/workspace -w /workspace zero-to-prod/gh repo clone OWNER/REPO
```

### Pull Requests
```bash
# List PRs
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh pr list

# Create PR
docker run -it --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh pr create

# View PR
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh pr view 123

# Checkout PR
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh pr checkout 123
```

### Issues
```bash
# List issues
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh issue list

# Create issue
docker run -it --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh issue create

# View issue
docker run --rm -v ~/.config/gh:/root/.config/gh -v $(pwd):/workspace -w /workspace zero-to-prod/gh issue view 456
```

## Volume Mounts Explained

1. **Config volume** (`-v ~/.config/gh:/root/.config/gh`): Persists authentication and settings
2. **Workspace volume** (`-v $(pwd):/workspace -w /workspace`): Provides git repository context

## Common Issues

**Error: "not a git repository"**
- Missing workspace mount or not in a git directory
- Solution: Add `-v $(pwd):/workspace -w /workspace` and ensure you're in a git repo

**Error: "authentication required"**
- Not authenticated with GitHub
- Solution: Run `docker run -it --rm -v ~/.config/gh:/root/.config/gh zero-to-prod/gh auth login`

**Error: "pull access denied"**
- Wrong image name
- Solution: Use `zero-to-prod/gh` not `gh` or GitHub repo names

## When to Use `-it` Flag

- **Use `-it`**: Interactive commands (auth login, pr create, issue create)
- **Omit `-it`**: Standard commands that don't require user input

## Best Practices

1. Always provide complete commands with all necessary volume mounts
2. Explain what each command does before suggesting it
3. Recommend the alias for frequent users
4. Check if user needs to authenticate first
5. Verify user is in a git repository for repo-specific commands
6. Use `-it` only for interactive operations

## Installation

```bash
# Quick install
curl -fsSL https://raw.githubusercontent.com/zero-to-prod/gh/main/install.sh | bash

# Manual
docker pull zero-to-prod/gh:latest
```

## Help Commands

```bash
# General help
docker run --rm zero-to-prod/gh --help

# Command help
docker run --rm zero-to-prod/gh [COMMAND] --help

# List all commands
docker run --rm zero-to-prod/gh --version
```

## Resources

- Docker Hub: https://hub.docker.com/r/zero-to-prod/gh
- Repository: https://github.com/zero-to-prod/gh
- Official Docs: https://cli.github.com/manual/