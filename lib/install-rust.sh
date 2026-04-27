#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/colors.sh"

install_rust_tools() {
    print_section "Installing Rust-based Tools"
    
    # Check if Rust is installed
    if ! command -v cargo &> /dev/null; then
        print_error "Rust is not installed. Installing..."
        
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
        source "$HOME/.cargo/env"
        
        print_success "Rust installed successfully"
    else
        print_success "Rust is already installed ($(rustc --version))"
    fi
    
    # Ensure cargo bin is in PATH
    export PATH="$HOME/.cargo/bin:$PATH"
    
    # Install feroxbuster
    print_info "Installing feroxbuster..."
    if command -v feroxbuster &> /dev/null; then
        print_warning "feroxbuster already installed, updating..."
        cargo install feroxbuster --force -q
    else
        cargo install feroxbuster -q
    fi
    print_success "feroxbuster installed"
    
    # Install rustscan
    print_info "Installing rustscan..."
    if command -v rustscan &> /dev/null; then
        print_warning "rustscan already installed, skipping..."
    else
        cargo install rustscan -q
    fi
    print_success "rustscan installed"
    
    # Install findomain
    print_info "Installing findomain..."
    if command -v findomain &> /dev/null; then
        print_warning "findomain already installed, updating..."
        cargo install findomain --force -q
    else
        cargo install findomain -q
    fi
    print_success "findomain installed"
    
    print_section "Rust Tools Installation Complete"
}

# Run installation if script is executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    install_rust_tools
fi
