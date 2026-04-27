#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/colors.sh"

INSTALL_DIR="$HOME/.local/bin"

install_go_tools() {
    print_section "Installing Go-based Tools"
    
    # Check if Go is installed
    if ! command -v go &> /dev/null; then
        print_error "Go is not installed. Installing Go..."
        
        GO_VERSION="1.22.0"
        wget -q "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -O /tmp/go.tar.gz
        sudo rm -rf /usr/local/go
        sudo tar -C /usr/local -xzf /tmp/go.tar.gz
        rm /tmp/go.tar.gz
        
        # Add Go to PATH if not already there
        if ! grep -q "/usr/local/go/bin" ~/.bashrc; then
            echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
            echo 'export PATH=$PATH:$HOME/go/bin' >> ~/.bashrc
        fi
        
        export PATH=$PATH:/usr/local/go/bin
        export PATH=$PATH:$HOME/go/bin
        
        print_success "Go ${GO_VERSION} installed successfully"
    else
        print_success "Go is already installed ($(go version))"
    fi
    
    # Ensure install directory exists
    mkdir -p "$INSTALL_DIR"
    
    # Read tools from config
    local config_file="$(dirname "$(dirname "${BASH_SOURCE[0]}")")/config/tools.conf"
    local total_tools=$(grep -v '^#' "$config_file" | grep -v '^$' | wc -l)
    local current=0
    
    while IFS='|' read -r tool_name repo description; do
        # Skip comments and empty lines
        [[ "$tool_name" =~ ^#.*$ ]] && continue
        [[ -z "$tool_name" ]] && continue
        
        ((current++))
        print_info "[$current/$total_tools] Installing $tool_name..."
        
        # Install the tool
        if go install "$repo" 2>/dev/null; then
            print_success "$tool_name installed successfully"
        else
            print_error "Failed to install $tool_name"
        fi
        
    done < "$config_file"
    
    # Ensure Go binaries are in PATH
    if [[ ":$PATH:" != *":$HOME/go/bin:"* ]]; then
        export PATH=$PATH:$HOME/go/bin
    fi
    
    print_section "Go Tools Installation Complete"
}

# Install gf patterns separately
install_gf_patterns() {
    print_info "Installing gf patterns..."
    
    local gf_dir="$HOME/.gf"
    
    if [ -d "$gf_dir" ]; then
        print_warning "gf patterns directory already exists, updating..."
        cd "$gf_dir" && git pull -q
    else
        git clone -q https://github.com/tomnomnom/gf.git /tmp/gf-repo
        mkdir -p "$gf_dir"
        cp /tmp/gf-repo/examples/*.json "$gf_dir/"
        rm -rf /tmp/gf-repo
    fi
    
    # Also install 1ndianl33t's patterns
    if [ -d "$gf_dir/1ndianl33t" ]; then
        cd "$gf_dir/1ndianl33t" && git pull -q
    else
        git clone -q https://github.com/1ndianl33t/Gf-Patterns.git "$gf_dir/1ndianl33t"
    fi
    
    print_success "gf patterns installed"
}

# Run installation if script is executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    install_go_tools
    install_gf_patterns
fi
