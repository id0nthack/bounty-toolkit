# Contributing to Bounty Toolkit

Thank you for considering contributing to Bounty Toolkit! This document provides guidelines for contributing to the project.

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:
- A clear, descriptive title
- Steps to reproduce the bug
- Expected behavior
- Actual behavior
- Your environment (OS, shell version, etc.)
- Relevant logs or error messages

### Suggesting Enhancements

We welcome suggestions for new features or improvements! Please create an issue with:
- A clear description of the enhancement
- Why this enhancement would be useful
- Any implementation ideas you have

### Adding New Tools

To suggest a new tool for inclusion:

1. **Create an issue** describing:
   - Tool name and GitHub repository
   - What the tool does
   - Why it's useful for bug bounty hunting
   - Installation method (Go/Python/Rust/Binary)

2. **For Pull Requests**, add the tool to the appropriate file:
   - Go tools: `config/tools.conf`
   - Python tools: `lib/install-python.sh`
   - Rust tools: `lib/install-rust.sh`

### Pull Request Process

1. **Fork the repository** and create a new branch from `main`
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make your changes** following the project's coding style

3. **Test your changes** thoroughly:
   - Run `./install.sh` in a clean environment
   - Test `./update.sh` and `./uninstall.sh`
   - Verify all tools install correctly

4. **Update documentation**:
   - Update README.md if adding new features
   - Update CHANGELOG.md with your changes
   - Update both English and Spanish documentation

5. **Commit your changes** with clear, descriptive messages:
   ```bash
   git commit -m "Add feature: description of changes"
   ```

6. **Push to your fork** and submit a pull request

7. **Wait for review** - maintainers will review your PR and may request changes

## Code Style Guidelines

### Shell Scripts

- Use `bash` (not `sh`)
- Include proper error handling with `set -e`
- Use meaningful variable names
- Add comments for complex logic
- Follow existing formatting patterns
- Use the color functions from `lib/colors.sh` for output

Example:
```bash
#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/colors.sh"

install_example_tool() {
    print_section "Installing Example Tool"
    
    if command -v example &> /dev/null; then
        print_warning "Example tool already installed"
        return
    fi
    
    print_info "Installing example..."
    go install github.com/example/tool@latest
    print_success "Example tool installed"
}
```

### Documentation

- Write clear, concise documentation
- Include examples where appropriate
- Update both English and Spanish versions
- Use proper markdown formatting
- Keep line length reasonable (80-100 characters)

## Project Structure

Understanding the project structure helps when contributing:

```
bounty-toolkit/
├── install.sh           # Main installer - orchestrates everything
├── update.sh            # Updates all tools
├── uninstall.sh        # Removes all tools
├── config/
│   ├── tools.conf      # Go tools definitions
│   └── api-keys.env.template
├── lib/
│   ├── colors.sh       # Output formatting functions
│   ├── install-go.sh   # Go tools installation logic
│   ├── install-python.sh  # Python tools installation logic
│   ├── install-rust.sh    # Rust tools installation logic
│   └── wordlists.sh    # Wordlist download logic
└── README.md
```

## Testing

Before submitting a PR, test in a clean environment:

```bash
# In a fresh Kali Linux VM or container
git clone https://github.com/your-fork/bounty-toolkit.git
cd bounty-toolkit
./install.sh

# Verify tools are installed
subfinder -version
nuclei -version
httpx -version

# Test update
./update.sh

# Test uninstall
./uninstall.sh
```

## What to Contribute

### High Priority
- Bug fixes
- New bug bounty tools
- Better error handling
- Documentation improvements
- Performance optimizations

### Medium Priority
- Additional wordlists
- Multi-distro support
- Configuration improvements
- Code refactoring

### Low Priority (Nice to Have)
- Docker support
- Automated tests
- GUI installer
- Configuration backup/restore

## Community Guidelines

- Be respectful and constructive
- Help others in issues and discussions
- Share knowledge and experiences
- Follow the [Code of Conduct](CODE_OF_CONDUCT.md)

## Questions?

If you have questions about contributing, feel free to:
- Open an issue with the "question" label
- Reach out to maintainers

Thank you for contributing to Bounty Toolkit! 🎯
