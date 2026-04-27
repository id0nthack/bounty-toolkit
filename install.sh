#!/bin/bash

# Bounty Toolkit - Main Installation Script
# Author: Marco
# Description: Automated installation of bug bounty tools
# Usage: ./install.sh [--all|--tools|--wordlists-only]

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/lib"
CONFIG_DIR="$SCRIPT_DIR/config"

# Source color functions
source "$LIB_DIR/colors.sh"

# Installation flags
INSTALL_ALL=false
INSTALL_TOOLS=false
INSTALL_WORDLISTS_ONLY=false

# Parse arguments
parse_args() {
    if [ $# -eq 0 ]; then
        INSTALL_ALL=true
        return
    fi
    
    while [ $# -gt 0 ]; do
        case "$1" in
            --all)
                INSTALL_ALL=true
                shift
                ;;
            --tools)
                INSTALL_TOOLS=true
                shift
                ;;
            --wordlists-only)
                INSTALL_WORDLISTS_ONLY=true
                shift
                ;;
            -h|--help)
                show_help
                exit 0
                ;;
            *)
                print_error "Unknown option: $1"
                show_help
                exit 1
                ;;
        esac
    done
}

show_help() {
    cat << EOF
Bounty Toolkit - Bug Bounty Tools Installer

Usage: ./install.sh [OPTIONS]

OPTIONS:
    --all               Install everything (default if no options provided)
    --tools             Install only bug bounty tools
    --wordlists-only    Install only wordlists
    -h, --help          Show this help message

Examples:
    ./install.sh                    # Install everything
    ./install.sh --all              # Install everything
    ./install.sh --tools            # Install only tools
    ./install.sh --wordlists-only   # Install only wordlists

EOF
}

# Check prerequisites
check_prerequisites() {
    print_section "Checking Prerequisites"
    
    # Check if running on Linux
    if [[ ! "$OSTYPE" =~ ^linux ]]; then
        print_error "This script only supports Linux systems"
        exit 1
    fi
    
    # Check if running as root
    if [ "$EUID" -eq 0 ]; then
        print_warning "Do not run this script as root!"
        print_info "The script will ask for sudo password when needed"
        exit 1
    fi
    
    # Check for required base packages
    local missing_packages=()
    
    command -v git >/dev/null 2>&1 || missing_packages+=("git")
    command -v curl >/dev/null 2>&1 || missing_packages+=("curl")
    command -v wget >/dev/null 2>&1 || missing_packages+=("wget")
    
    if [ ${#missing_packages[@]} -ne 0 ]; then
        print_warning "Missing required packages: ${missing_packages[*]}"
        print_info "Installing missing packages..."
        
        sudo apt update -qq
        sudo apt install -y "${missing_packages[@]}"
        
        print_success "Required packages installed"
    else
        print_success "All prerequisites met"
    fi
    
    # Create necessary directories
    mkdir -p "$HOME/.local/bin"
    mkdir -p "$HOME/.config/bounty-toolkit"
    
    # Ensure ~/.local/bin is in PATH
    if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
        print_info "Adding ~/.local/bin to PATH..."
        
        # Add to .bashrc if not already there
        if ! grep -q 'export PATH="$HOME/.local/bin:$PATH"' ~/.bashrc; then
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
        fi
        
        export PATH="$HOME/.local/bin:$PATH"
        print_success "PATH updated (restart shell or run: source ~/.bashrc)"
    fi
}

# Setup API keys configuration
setup_api_keys() {
    print_section "Setting Up API Keys Configuration"
    
    local api_keys_file="$HOME/.config/bounty-toolkit/api-keys.env"
    
    if [ ! -f "$api_keys_file" ]; then
        cp "$CONFIG_DIR/api-keys.env.template" "$api_keys_file"
        print_success "API keys template copied to: $api_keys_file"
        print_info "Edit this file to add your API keys"
        print_info "Then source it: source $api_keys_file"
    else
        print_warning "API keys file already exists at: $api_keys_file"
    fi
}

# Install nuclei templates
install_nuclei_templates() {
    print_section "Installing Nuclei Templates"
    
    if command -v nuclei &> /dev/null; then
        print_info "Updating nuclei templates..."
        nuclei -update-templates -silent
        print_success "Nuclei templates updated"
    else
        print_warning "Nuclei not installed yet, templates will be installed on first run"
    fi
}

# Configure subfinder
configure_subfinder() {
    print_section "Configuring Subfinder"
    
    local subfinder_config="$HOME/.config/subfinder/provider-config.yaml"
    
    if [ ! -f "$subfinder_config" ]; then
        mkdir -p "$HOME/.config/subfinder"
        
        cat > "$subfinder_config" << 'EOF'
# Subfinder Provider Configuration
# Add your API keys below

# Free APIs (No key required)
# - crtsh
# - hackertarget  
# - rapiddns
# - alienvault

# APIs requiring keys
virustotal: []
# - YOUR_VIRUSTOTAL_API_KEY

securitytrails: []
# - YOUR_SECURITYTRAILS_API_KEY

censys:
  - YOUR_CENSYS_API_ID:YOUR_CENSYS_SECRET

shodan: []
# - YOUR_SHODAN_API_KEY

github: []
# - YOUR_GITHUB_TOKEN

chaos: []
# - YOUR_CHAOS_API_KEY
EOF
        
        print_success "Subfinder config created at: $subfinder_config"
        print_info "Edit this file to add your API keys"
    else
        print_warning "Subfinder config already exists"
    fi
}

# Health check
run_health_check() {
    print_section "Running Health Check"
    
    local tools_to_check=(
        "subfinder" "assetfinder" "httpx" "nuclei" "ffuf"
        "waybackurls" "gau" "katana" "anew" "gf"
    )
    
    local failed_tools=()
    
    for tool in "${tools_to_check[@]}"; do
        if command -v "$tool" &> /dev/null; then
            print_success "$tool is available"
        else
            print_error "$tool is NOT available"
            failed_tools+=("$tool")
        fi
    done
    
    echo ""
    
    if [ ${#failed_tools[@]} -eq 0 ]; then
        print_success "All critical tools are installed and available!"
    else
        print_warning "Some tools failed to install: ${failed_tools[*]}"
        print_info "You may need to restart your shell or run: source ~/.bashrc"
    fi
}

# Display post-installation message
show_completion_message() {
    print_section "Installation Complete!"
    
    echo ""
    print_info "Next Steps:"
    echo ""
    echo "  1. Restart your shell or run:"
    echo "     ${CYAN}source ~/.bashrc${NC}"
    echo ""
    echo "  2. Configure your API keys:"
    echo "     ${CYAN}nano ~/.config/bounty-toolkit/api-keys.env${NC}"
    echo "     ${CYAN}nano ~/.config/subfinder/provider-config.yaml${NC}"
    echo ""
    echo "  3. Source your API keys:"
    echo "     ${CYAN}source ~/.config/bounty-toolkit/api-keys.env${NC}"
    echo ""
    echo "  4. Wordlists location:"
    echo "     ${CYAN}$HOME/wordlists/${NC}"
    echo ""
    echo "  5. Update tools anytime:"
    echo "     ${CYAN}./update.sh${NC}"
    echo ""
    print_success "Happy Hunting! 🎯"
    echo ""
}

# Main installation function
main() {
    parse_args "$@"
    
    print_banner
    
    check_prerequisites
    
    if [ "$INSTALL_WORDLISTS_ONLY" = true ]; then
        source "$LIB_DIR/wordlists.sh"
        download_wordlists
        show_completion_message
        exit 0
    fi
    
    if [ "$INSTALL_ALL" = true ] || [ "$INSTALL_TOOLS" = true ]; then
        # Install Go tools
        source "$LIB_DIR/install-go.sh"
        install_go_tools
        install_gf_patterns
        
        # Install Python tools
        source "$LIB_DIR/install-python.sh"
        install_python_tools
        install_js_tools
        
        # Install Rust tools
        source "$LIB_DIR/install-rust.sh"
        install_rust_tools
        
        # Configure tools
        setup_api_keys
        configure_subfinder
        install_nuclei_templates
    fi
    
    if [ "$INSTALL_ALL" = true ]; then
        # Download wordlists
        source "$LIB_DIR/wordlists.sh"
        download_wordlists
    fi
    
    # Run health check
    run_health_check
    
    # Show completion message
    show_completion_message
}

# Run main function
main "$@"
