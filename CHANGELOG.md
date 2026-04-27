# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-04-26

### Added
- Initial release of Bounty Toolkit
- Automated installation of 40+ bug bounty tools
- Support for Go, Python, and Rust tools
- Automated wordlist downloads (SecLists, Assetnote, OneListForAll, etc.)
- API keys configuration template
- Nuclei templates auto-installation and updates
- Subfinder provider configuration
- Update script for all tools
- Uninstall script with cleanup options
- Health check after installation
- Bilingual documentation (English & Spanish)
- MIT License

### Tools Included
- **Subdomain Enumeration**: subfinder, assetfinder, amass, chaos-client, dnsx, findomain
- **HTTP Probing**: httpx, httprobe
- **URL Discovery**: waybackurls, gau, katana, hakrawler, gospider
- **Vulnerability Scanning**: nuclei, dalfox, sqlmap, xsstrike, crlfuzz
- **JavaScript Analysis**: subjs, linkfinder, secretfinder, truffleHog, jsluice
- **Fuzzing**: ffuf, gobuster, dirsearch, feroxbuster
- **Screenshot**: gowitness, aquatone, eyewitness
- **Subdomain Takeover**: subjack
- **Utilities**: anew, qsreplace, unfurl, gf, meg, html-tool, urldedupe

### Features
- Clean installation in `~/.local/` to avoid system pollution
- Automatic PATH configuration
- Support for multiple installation modes (--all, --tools, --wordlists-only)
- Safe uninstallation preserving language runtimes
- Colored terminal output for better UX
- Error handling and health checks

## [Unreleased]

### Planned
- Multi-distro support (Ubuntu, Parrot OS, Arch Linux)
- Docker image option
- Encrypted API key storage
- Automated nuclei templates update via cron
- Custom tool selection during installation
- Configuration backup/restore functionality
