# Bounty Toolkit

<div align="center">

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Platform](https://img.shields.io/badge/platform-Linux-green.svg)
![Shell](https://img.shields.io/badge/shell-bash-yellow.svg)

**Automated installation and configuration of bug bounty tools for Kali Linux**

[English](#english) | [Español](./README.es.md)

</div>

---

## English

### 📋 Overview

**Bounty Toolkit** is an automated installer for bug bounty and reconnaissance tools, similar to PimpMyKali but specifically focused on bug bounty hunting workflows. It streamlines the setup of essential tools used in security research and vulnerability discovery.

### ✨ Features

- 🚀 **One-command installation** of 40+ bug bounty tools
- 📦 **Automated wordlist downloads** (SecLists, Assetnote, OneListForAll, etc.)
- 🔧 **Smart configuration** of API keys and tool settings
- 🔄 **Easy updates** for all installed tools
- 🎯 **Clean uninstallation** when needed
- 🛡️ **Safe installation** in user directories (no system pollution)

### 🛠️ Installed Tools

#### Subdomain Enumeration
- subfinder, assetfinder, amass, chaos-client, dnsx, findomain

#### HTTP Probing
- httpx, httprobe

#### URL Discovery
- waybackurls, gau, katana, hakrawler, gospider

#### Vulnerability Scanning
- nuclei (with auto-updated templates), dalfox, sqlmap, xsstrike, crlfuzz

#### JavaScript Analysis
- subjs, linkfinder, secretfinder, truffleHog, jsluice

#### Fuzzing & Discovery
- ffuf, gobuster, dirsearch, feroxbuster

#### Screenshot & Visualization
- gowitness, aquatone, eyewitness

#### Subdomain Takeover
- subjack

#### Utilities
- anew, qsreplace, unfurl, gf (with patterns), meg, html-tool, urldedupe

### 📥 Installation

```bash
# Clone the repository
git clone https://github.com/id0nthack/bounty-toolkit.git
cd bounty-toolkit

# Make scripts executable
chmod +x install.sh update.sh uninstall.sh

# Run the installer
./install.sh
```

#### Installation Options

```bash
# Install everything (default)
./install.sh

# Install only tools (no wordlists)
./install.sh --tools

# Install only wordlists
./install.sh --wordlists-only
```

### 🔧 Configuration

#### API Keys Setup

After installation, configure your API keys:

```bash
# Edit the API keys file
nano ~/.config/bounty-toolkit/api-keys.env

# Edit subfinder config
nano ~/.config/subfinder/provider-config.yaml

# Source your API keys
source ~/.config/bounty-toolkit/api-keys.env
```

#### Supported API Providers

- SecurityTrails
- VirusTotal
- Censys
- Shodan
- GitHub
- Chaos (ProjectDiscovery)
- FOFA

### 📚 Wordlists

Wordlists are installed in `~/wordlists/` with convenient symlinks:

- `subdomains-5k.txt` - Top 5,000 subdomains
- `subdomains-20k.txt` - Top 20,000 subdomains
- `subdomains-110k.txt` - Top 110,000 subdomains
- `common-dirs.txt` - Common directories
- `raft-dirs.txt` - RAFT directories
- `params.txt` - Parameter names

### 🔄 Updating Tools

```bash
# Update all tools to latest versions
./update.sh
```

This will update:
- All Go-based tools
- All Python tools
- Rust tools (feroxbuster, rustscan, findomain)
- Nuclei templates
- Wordlists repositories

### 🗑️ Uninstallation

```bash
# Remove all installed tools and configurations
./uninstall.sh
```

The uninstaller will:
- Remove all installed tools
- Clean up configurations
- Optionally remove wordlists
- Preserve language runtimes (Go, Rust, Python)

### 📂 Directory Structure

```
bounty-toolkit/
├── install.sh              # Main installer
├── update.sh               # Update script
├── uninstall.sh           # Uninstall script
├── config/
│   ├── tools.conf         # Tool definitions
│   └── api-keys.env.template
├── lib/
│   ├── colors.sh          # Output formatting
│   ├── install-go.sh      # Go tools installer
│   ├── install-python.sh  # Python tools installer
│   ├── install-rust.sh    # Rust tools installer
│   └── wordlists.sh       # Wordlists downloader
└── README.md
```

### 🔍 Tool Locations

- **Binaries**: `~/.local/bin/` (automatically added to PATH)
- **Tool data**: `~/.local/share/bounty-toolkit/`
- **Configurations**: `~/.config/bounty-toolkit/`
- **Wordlists**: `~/wordlists/`

### 🐛 Troubleshooting

#### Tools not found after installation

```bash
# Restart your shell or reload configuration
source ~/.bashrc

# Or manually add to PATH
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
```

#### Permission issues

Make sure you're NOT running as root:
```bash
# Run as normal user
./install.sh

# The script will ask for sudo when needed
```

### 🤝 Contributing

Contributions are welcome! Feel free to:

- Report bugs
- Suggest new tools to include
- Improve documentation
- Submit pull requests

### 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

### ⚠️ Disclaimer

This toolkit is intended for authorized security testing and bug bounty programs only. Always ensure you have proper authorization before testing any systems. The authors assume no liability for misuse of these tools.

### 🙏 Acknowledgments

- All the amazing tool developers in the bug bounty community
- [ProjectDiscovery](https://github.com/projectdiscovery) for their excellent tools
- [TomNomNom](https://github.com/tomnomnom) for essential utilities
- The [SecLists](https://github.com/danielmiessler/SecLists) project

---

**Happy Hunting! 🎯**
