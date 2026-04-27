#!/bin/bash

# Bounty Toolkit - Update Script
# Updates all installed tools to their latest versions

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LIB_DIR="$SCRIPT_DIR/lib"

# Source color functions
source "$LIB_DIR/colors.sh"

print_banner

print_section "Updating Bounty Toolkit"

# Update Go tools
update_go_tools() {
    print_section "Updating Go Tools"
    
    if ! command -v go &> /dev/null; then
        print_warning "Go is not installed, skipping Go tools update"
        return
    fi
    
    local config_file="$SCRIPT_DIR/config/tools.conf"
    
    while IFS='|' read -r tool_name repo description; do
        [[ "$tool_name" =~ ^#.*$ ]] && continue
        [[ -z "$tool_name" ]] && continue
        
        if command -v "$tool_name" &> /dev/null; then
            print_info "Updating $tool_name..."
            go install "$repo" 2>/dev/null && print_success "$tool_name updated" || print_error "Failed to update $tool_name"
        fi
    done < "$config_file"
    
    # Update gf patterns
    print_info "Updating gf patterns..."
    if [ -d "$HOME/.gf" ]; then
        cd "$HOME/.gf" && git pull -q
        if [ -d "$HOME/.gf/1ndianl33t" ]; then
            cd "$HOME/.gf/1ndianl33t" && git pull -q
        fi
        print_success "gf patterns updated"
    fi
}

# Update Python tools
update_python_tools() {
    print_section "Updating Python Tools"
    
    if ! command -v python3 &> /dev/null; then
        print_warning "Python3 is not installed, skipping Python tools update"
        return
    fi
    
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
            print_info "Updating $tool_name..."
            (cd "$tool_dir" && git pull -q) && print_success "$tool_name updated" || print_error "Failed to update $tool_name"
        fi
    done
    
    # Update pip packages
    print_info "Updating pip packages..."
    pip3 install --upgrade arjun truffleHog -q 2>/dev/null && print_success "pip packages updated" || print_warning "Some pip packages failed to update"
}

# Update Rust tools
update_rust_tools() {
    print_section "Updating Rust Tools"
    
    if ! command -v cargo &> /dev/null; then
        print_warning "Rust is not installed, skipping Rust tools update"
        return
    fi
    
    local rust_tools=("feroxbuster" "rustscan" "findomain")
    
    for tool in "${rust_tools[@]}"; do
        if command -v "$tool" &> /dev/null; then
            print_info "Updating $tool..."
            cargo install "$tool" --force -q 2>/dev/null && print_success "$tool updated" || print_error "Failed to update $tool"
        fi
    done
}

# Update Nuclei templates
update_nuclei_templates() {
    print_section "Updating Nuclei Templates"
    
    if command -v nuclei &> /dev/null; then
        print_info "Updating nuclei templates..."
        nuclei -update-templates -silent
        print_success "Nuclei templates updated"
    else
        print_warning "Nuclei is not installed"
    fi
}

# Update wordlists
update_wordlists() {
    print_section "Updating Wordlists"
    
    local wordlists_dir="$HOME/wordlists"
    
    if [ ! -d "$wordlists_dir" ]; then
        print_warning "Wordlists directory not found, skipping"
        return
    fi
    
    local wordlist_repos=(
        "SecLists"
        "assetnote"
        "OneListForAll"
        "n0kovo_subdomains"
        "fuzzdb"
        "PayloadsAllTheThings"
    )
    
    for repo in "${wordlist_repos[@]}"; do
        if [ -d "$wordlists_dir/$repo" ]; then
            print_info "Updating $repo..."
            (cd "$wordlists_dir/$repo" && git pull -q) && print_success "$repo updated" || print_error "Failed to update $repo"
        fi
    done
}

# Main update function
main() {
    update_go_tools
    update_python_tools
    update_rust_tools
    update_nuclei_templates
    update_wordlists
    
    print_section "Update Complete!"
    print_success "All tools have been updated to their latest versions"
    echo ""
}

main
