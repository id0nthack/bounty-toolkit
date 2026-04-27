#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/colors.sh"

WORDLISTS_DIR="$HOME/wordlists"

download_wordlists() {
    print_section "Downloading Wordlists"
    
    mkdir -p "$WORDLISTS_DIR"
    cd "$WORDLISTS_DIR" || exit 1
    
    # SecLists
    print_info "Downloading SecLists (this may take a while)..."
    if [ -d "$WORDLISTS_DIR/SecLists" ]; then
        print_warning "SecLists already exists, updating..."
        cd "$WORDLISTS_DIR/SecLists" && git pull -q
        cd "$WORDLISTS_DIR"
    else
        git clone -q --depth 1 https://github.com/danielmiessler/SecLists.git
    fi
    print_success "SecLists downloaded"
    
    # Assetnote Wordlists
    print_info "Downloading Assetnote wordlists..."
    if [ -d "$WORDLISTS_DIR/assetnote" ]; then
        print_warning "Assetnote wordlists already exist, updating..."
        cd "$WORDLISTS_DIR/assetnote" && git pull -q
        cd "$WORDLISTS_DIR"
    else
        git clone -q --depth 1 https://github.com/assetnote/commonspeak2-wordlists.git assetnote
    fi
    print_success "Assetnote wordlists downloaded"
    
    # OneListForAll
    print_info "Downloading OneListForAll..."
    if [ -d "$WORDLISTS_DIR/OneListForAll" ]; then
        print_warning "OneListForAll already exists, updating..."
        cd "$WORDLISTS_DIR/OneListForAll" && git pull -q
        cd "$WORDLISTS_DIR"
    else
        git clone -q --depth 1 https://github.com/six2dez/OneListForAll.git
    fi
    print_success "OneListForAll downloaded"
    
    # n0kovo subdomains wordlist
    print_info "Downloading n0kovo subdomains wordlist..."
    if [ -d "$WORDLISTS_DIR/n0kovo_subdomains" ]; then
        print_warning "n0kovo subdomains already exists, updating..."
        cd "$WORDLISTS_DIR/n0kovo_subdomains" && git pull -q
        cd "$WORDLISTS_DIR"
    else
        git clone -q --depth 1 https://github.com/n0kovo/n0kovo_subdomains.git n0kovo_subdomains
    fi
    print_success "n0kovo subdomains downloaded"
    
    # FuzzDB
    print_info "Downloading FuzzDB..."
    if [ -d "$WORDLISTS_DIR/fuzzdb" ]; then
        print_warning "FuzzDB already exists, updating..."
        cd "$WORDLISTS_DIR/fuzzdb" && git pull -q
        cd "$WORDLISTS_DIR"
    else
        git clone -q --depth 1 https://github.com/fuzzdb-project/fuzzdb.git
    fi
    print_success "FuzzDB downloaded"
    
    # PayloadsAllTheThings
    print_info "Downloading PayloadsAllTheThings..."
    if [ -d "$WORDLISTS_DIR/PayloadsAllTheThings" ]; then
        print_warning "PayloadsAllTheThings already exists, updating..."
        cd "$WORDLISTS_DIR/PayloadsAllTheThings" && git pull -q
        cd "$WORDLISTS_DIR"
    else
        git clone -q --depth 1 https://github.com/swisskyrepo/PayloadsAllTheThings.git
    fi
    print_success "PayloadsAllTheThings downloaded"
    
    # Create symlinks for easy access
    print_info "Creating convenient symlinks..."
    
    # Common subdomain wordlists
    ln -sf "$WORDLISTS_DIR/SecLists/Discovery/DNS/subdomains-top1million-5000.txt" "$WORDLISTS_DIR/subdomains-5k.txt" 2>/dev/null
    ln -sf "$WORDLISTS_DIR/SecLists/Discovery/DNS/subdomains-top1million-20000.txt" "$WORDLISTS_DIR/subdomains-20k.txt" 2>/dev/null
    ln -sf "$WORDLISTS_DIR/SecLists/Discovery/DNS/subdomains-top1million-110000.txt" "$WORDLISTS_DIR/subdomains-110k.txt" 2>/dev/null
    
    # Common directory wordlists
    ln -sf "$WORDLISTS_DIR/SecLists/Discovery/Web-Content/common.txt" "$WORDLISTS_DIR/common-dirs.txt" 2>/dev/null
    ln -sf "$WORDLISTS_DIR/SecLists/Discovery/Web-Content/raft-large-directories.txt" "$WORDLISTS_DIR/raft-dirs.txt" 2>/dev/null
    
    # Common parameter wordlists
    ln -sf "$WORDLISTS_DIR/SecLists/Discovery/Web-Content/burp-parameter-names.txt" "$WORDLISTS_DIR/params.txt" 2>/dev/null
    
    print_success "Symlinks created"
    
    # Display wordlists location
    print_section "Wordlists Download Complete"
    print_info "Wordlists location: $WORDLISTS_DIR"
    echo ""
    print_info "Quick access symlinks:"
    echo "  - $WORDLISTS_DIR/subdomains-5k.txt"
    echo "  - $WORDLISTS_DIR/subdomains-20k.txt"
    echo "  - $WORDLISTS_DIR/subdomains-110k.txt"
    echo "  - $WORDLISTS_DIR/common-dirs.txt"
    echo "  - $WORDLISTS_DIR/raft-dirs.txt"
    echo "  - $WORDLISTS_DIR/params.txt"
    echo ""
}

# Run download if script is executed directly
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    download_wordlists
fi
