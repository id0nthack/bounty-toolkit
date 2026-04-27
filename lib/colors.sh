#!/bin/bash

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# Logging functions
print_banner() {
    echo -e "${CYAN}"
    cat << "EOF"
    ____                   __           ______            ____    _ __ 
   / __ )____  __  ______  / /___  __   /_  __/___  ____  / / /__(_) /_
  / __  / __ \/ / / / __ \/ __/ / / /____/ / / __ \/ __ \/ / //_/ / __/
 / /_/ / /_/ / /_/ / / / / /_/ /_/ /_____/ / / /_/ / /_/ / / ,< / / /_  
/_____/\____/\__,_/_/ /_/\__/\__, /     /_/  \____/\____/_/_/|_/_/\__/  
                            /____/                                       
EOF
    echo -e "${NC}"
    echo -e "${WHITE}Bug Bounty Toolkit - Automated Installation${NC}"
    echo -e "${BLUE}https://github.com/yourusername/bounty-toolkit${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_info() {
    echo -e "${BLUE}[*]${NC} $1"
}

print_section() {
    echo ""
    echo -e "${PURPLE}==>${NC} ${WHITE}$1${NC}"
    echo ""
}
