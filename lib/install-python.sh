#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/colors.sh"

install_python_tools() {
    print_section "Installing Python-based Tools"
    
    # Check if Python3 is installed
    if ! command -v python3 &> /dev/null; then
        print_error "Python3 is not installed. Installing..."
        sudo apt update -qq
        sudo apt install -y python3 python3-pip python3-venv
        print_success "Python3 installed successfully"
    else
        print_success "Python3 is already installed ($(python3 --version))"
    fi
    
    # Ensure pip is up to date
    python3 -m pip install --upgrade pip -q
    
    # Install core Python tools
    local tools=(
        "sqlmap"
        "xsstrike"
        "dirsearch"
        "arjun"
        "corsy"
        "paramspider"
        "truffleHog"
    )
    
    local total=${#tools[@]}
    local current=0
    
    for tool in "${tools[@]}"; do
        ((current++))
        print_info "[$current/$total] Installing $tool..."
        
        case "$tool" in
            "sqlmap")
                if [ -d "$HOME/.local/share/sqlmap" ]; then
                    print_warning "sqlmap already exists, updating..."
                    cd "$HOME/.local/share/sqlmap" && git pull -q
                else
                    git clone -q --depth 1 https://github.com/sqlmapproject/sqlmap.git "$HOME/.local/share/sqlmap"
                    sudo ln -sf "$HOME/.local/share/sqlmap/sqlmap.py" /usr/local/bin/sqlmap 2>/dev/null || \
                    ln -sf "$HOME/.local/share/sqlmap/sqlmap.py" "$HOME/.local/bin/sqlmap"
                fi
                print_success "sqlmap installed"
                ;;
                
            "xsstrike")
                if [ -d "$HOME/.local/share/XSStrike" ]; then
                    print_warning "XSStrike already exists, updating..."
                    cd "$HOME/.local/share/XSStrike" && git pull -q
                else
                    git clone -q https://github.com/s0md3v/XSStrike.git "$HOME/.local/share/XSStrike"
                    pip3 install -r "$HOME/.local/share/XSStrike/requirements.txt" -q
                    
                    # Create wrapper script
                    cat > "$HOME/.local/bin/xsstrike" << 'EOF'
#!/bin/bash
python3 "$HOME/.local/share/XSStrike/xsstrike.py" "$@"
EOF
                    chmod +x "$HOME/.local/bin/xsstrike"
                fi
                print_success "XSStrike installed"
                ;;
                
            "dirsearch")
                if [ -d "$HOME/.local/share/dirsearch" ]; then
                    print_warning "dirsearch already exists, updating..."
                    cd "$HOME/.local/share/dirsearch" && git pull -q
                else
                    git clone -q https://github.com/maurosoria/dirsearch.git "$HOME/.local/share/dirsearch"
                    pip3 install -r "$HOME/.local/share/dirsearch/requirements.txt" -q
                    
                    # Create wrapper script
                    cat > "$HOME/.local/bin/dirsearch" << 'EOF'
#!/bin/bash
python3 "$HOME/.local/share/dirsearch/dirsearch.py" "$@"
EOF
                    chmod +x "$HOME/.local/bin/dirsearch"
                fi
                print_success "dirsearch installed"
                ;;
                
            "arjun")
                pip3 install arjun -q
                print_success "arjun installed"
                ;;
                
            "corsy")
                if [ -d "$HOME/.local/share/Corsy" ]; then
                    print_warning "Corsy already exists, updating..."
                    cd "$HOME/.local/share/Corsy" && git pull -q
                else
                    git clone -q https://github.com/s0md3v/Corsy.git "$HOME/.local/share/Corsy"
                    pip3 install -r "$HOME/.local/share/Corsy/requirements.txt" -q
                    
                    # Create wrapper script
                    cat > "$HOME/.local/bin/corsy" << 'EOF'
#!/bin/bash
python3 "$HOME/.local/share/Corsy/corsy.py" "$@"
EOF
                    chmod +x "$HOME/.local/bin/corsy"
                fi
                print_success "Corsy installed"
                ;;
                
            "paramspider")
                if [ -d "$HOME/.local/share/ParamSpider" ]; then
                    print_warning "ParamSpider already exists, updating..."
                    cd "$HOME/.local/share/ParamSpider" && git pull -q
                else
                    git clone -q https://github.com/devanshbatham/ParamSpider.git "$HOME/.local/share/ParamSpider"
                    pip3 install -r "$HOME/.local/share/ParamSpider/requirements.txt" -q
                    
                    # Create wrapper script
                    cat > "$HOME/.local/bin/paramspider" << 'EOF'
#!/bin/bash
python3 "$HOME/.local/share/ParamSpider/paramspider.py" "$@"
EOF
                    chmod +x "$HOME/.local/bin/paramspider"
                fi
                print_success "ParamSpider installed"
                ;;
                
            "truffleHog")
                pip3 install truffleHog -q
                print_success "truffleHog installed"
                ;;
        esac
    done
    
    print_section "Python Tools Installation Complete"
}

# Install additional JavaScript analysis tools
install_js_tools() {
    print_info "Installing JavaScript analysis tools..."
    
    # LinkFinder
    if [ -d "$HOME/.local/share/LinkFinder" ]; then
        print_warning "LinkFinder already exists, updating..."
        cd "$HOME/.local/share/LinkFinder" && git pull -q
    else
        git clone -q https://github.com/GerbenJavado/LinkFinder.git "$HOME/.local/share/LinkFinder"
        pip3 install -r "$HOME/.local/share/LinkFinder/requirements.txt" -q
        
        cat > "$HOME/.local/bin/linkfinder" << 'EOF'
#!/bin/bash
python3 "$HOME/.local/share/LinkFinder/linkfinder.py" "$@"
EOF
        chmod +x "$HOME/.local/bin/linkfinder"
    fi
    print_success "LinkFinder installed"
    
    # SecretFinder
    if [ -d "$HOME/.local/share/SecretFinder" ]; then
        print_warning "SecretFinder already exists, updating..."
        cd "$HOME/.local/share/SecretFinder" && git pull -q
    else
        git clone -q https://github.com/m4ll0k/SecretFinder.git "$HOME/.local/share/SecretFinder"
        pip3 install -r "$HOME/.local/share/SecretFinder/requirements.txt" -q
        
        cat > "$HOME/.local/bin/secretfinder" << 'EOF'
#!/bin/bash
python3 "$HOME/.local/share/SecretFinder/SecretFinder.py" "$@"
EOF
        chmod +x "$HOME/.local/bin/secretfinder"
    fi
    print_success "SecretFinder installed"
}

# Run installation if script is executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    install_python_tools
    install_js_tools
fi
