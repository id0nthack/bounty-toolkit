#!/bin/bash

# Bounty Toolkit - Uninstall Script
# Removes all installed tools and configurations

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/lib"

# Source color functions
source "$LIB_DIR/colors.sh"

print_banner

print_warning "This will remove all Bounty Toolkit tools and configurations"
echo ""
read -p "Are you sure you want to continue? (yes/no): " confirm

if [ "$confirm" != "yes" ]; then
    print_info "Uninstallation cancelled"
    exit 0
fi

echo ""
read -p "Remove wordlists as well? (yes/no): " remove_wordlists

print_section "Uninstalling Bounty Toolkit"

# Remove Go tools
remove_go_tools() {
    print_info "Removing Go tools..."
    
    local config_file="$SCRIPT_DIR/config/tools.conf"
    
    while IFS='|' read -r tool_name repo description; do
        [[ "$tool_name" =~ ^#.*$ ]] && continue
        [[ -z "$tool_name" ]] && continue
        
        if command -v "$tool_name" &> /dev/null; then
            rm -f "$HOME/go/bin/$tool_name" 2>/dev/null
            rm -f "$HOME/.local/bin/$tool_name" 2>/dev/null
            print_success "Removed $tool_name"
        fi
    done < "$config_file"
    
    # Remove gf patterns
    if [ -d "$HOME/.gf" ]; then
        rm -rf "$HOME/.gf"
        print_success "Removed gf patterns"
    fi
}

# Remove Python tools
remove_python_tools() {
    print_info "Removing Python tools..."
    
    local tools_dirs=(
        "$HOME/.local/share/sqlmap"
        "$HOME/.local/share/XSStrike"
        "$HOME/.local/share/dirsearch"
        "$HOME/.local/share/Corsy"
        "$HOME/.local/share/ParamSpider"
        "$HOME/.local/share/LinkFinder"
        "$HOME/.local/share/SecretFinder"
    )
    
    for tool_dir in "${tools_dirs[@]}"; do
        if [ -d "$tool_dir" ]; then
            tool_name=$(basename "$tool_dir")
            rm -rf "$tool_dir"
            rm -f "$HOME/.local/bin/$(echo $tool_name | tr '[:upper:]' '[:lower:]')" 2>/dev/null
            print_success "Removed $tool_name"
        fi
    done
    
    # Remove pip packages
    pip3 uninstall -y arjun truffleHog 2>/dev/null
    print_success "Removed pip packages"
}

# Remove Rust tools
remove_rust_tools() {
    print_info "Removing Rust tools..."
    
    local rust_tools=("feroxbuster" "rustscan" "findomain")
    
    for tool in "${rust_tools[@]}"; do
        if command -v "$tool" &> /dev/null; then
            rm -f "$HOME/.cargo/bin/$tool" 2>/dev/null
            print_success "Removed $tool"
        fi
    done
}

# Remove configurations
remove_configurations() {
    print_info "Removing configurations..."
    
    # Remove config directory
    if [ -d "$HOME/.config/bounty-toolkit" ]; then
        rm -rf "$HOME/.config/bounty-toolkit"
        print_success "Removed bounty-toolkit config"
    fi
    
    # Remove subfinder config
    if [ -d "$HOME/.config/subfinder" ]; then
        read -p "Remove subfinder configuration? (yes/no): " remove_subfinder
        if [ "$remove_subfinder" = "yes" ]; then
            rm -rf "$HOME/.config/subfinder"
            print_success "Removed subfinder config"
        fi
    fi
    
    # Remove nuclei templates
    if [ -d "$HOME/nuclei-templates" ]; then
        read -p "Remove nuclei templates? (yes/no): " remove_nuclei
        if [ "$remove_nuclei" = "yes" ]; then
            rm -rf "$HOME/nuclei-templates"
            print_success "Removed nuclei templates"
        fi
    fi
}

# Remove wordlists
remove_wordlists_func() {
    if [ "$remove_wordlists" = "yes" ]; then
        print_info "Removing wordlists..."
        
        if [ -d "$HOME/wordlists" ]; then
            rm -rf "$HOME/wordlists"
            print_success "Removed wordlists directory"
        fi
    else
        print_info "Keeping wordlists directory"
    fi
}

# Main uninstall function
main() {
    remove_go_tools
    remove_python_tools
    remove_rust_tools
    remove_configurations
    remove_wordlists_func
    
    print_section "Uninstallation Complete!"
    
    print_info "The following were NOT removed (manual cleanup if needed):"
    echo "  - Go installation (/usr/local/go)"
    echo "  - Rust installation (~/.cargo)"
    echo "  - Python packages"
    echo "  - ~/.local/bin directory"
    echo ""
    
    print_success "Bounty Toolkit has been uninstalled"
    print_info "You can reinstall anytime by running ./install.sh"
    echo ""
}

main
