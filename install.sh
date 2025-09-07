#!/bin/bash

# TuxTech Monitor Installation Script
# This script installs the TuxTech server monitoring tool

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'
BOLD='\033[1m'

# Installation directories
INSTALL_DIR="/usr/local/bin"
PROFILE_DIR="/etc/profile.d"
LOG_DIR="/var/log"

# Display banner
display_banner() {
    echo -e "${CYAN}${BOLD}"
    cat << "EOF"
    
    ████████╗██╗   ██╗██╗  ██╗████████╗███████╗ ██████╗██╗  ██╗
    ╚══██╔══╝██║   ██║╚██╗██╔╝╚══██╔══╝██╔════╝██╔════╝██║  ██║
       ██║   ██║   ██║ ╚███╔╝    ██║   █████╗  ██║     ███████║
       ██║   ██║   ██║ ██╔██╗    ██║   ██╔══╝  ██║     ██╔══██║
       ██║   ╚██████╔╝██╔╝ ██╗   ██║   ███████╗╚██████╗██║  ██║
       ╚═╝    ╚═════╝ ╚═╝  ╚═╝   ╚═╝   ╚══════╝ ╚═════╝╚═╝  ╚═╝
    
                    MONITOR INSTALLATION SCRIPT
EOF
    echo -e "${NC}"
}

# Check if running as root
check_root() {
    if [[ $EUID -ne 0 ]]; then
        echo -e "${RED}This script must be run as root (use sudo)${NC}"
        exit 1
    fi
}

# Check dependencies
check_dependencies() {
    echo -e "${BLUE}Checking dependencies...${NC}"
    
    local missing_deps=()
    
    # Check for required commands
    for cmd in bash hostname date uptime; do
        if ! command -v $cmd &> /dev/null; then
            missing_deps+=($cmd)
        fi
    done
    
    # Check for network tools
    if ! command -v ss &> /dev/null && ! command -v netstat &> /dev/null; then
        echo -e "${YELLOW}Warning: Neither 'ss' nor 'netstat' found.${NC}"
        echo -e "${YELLOW}Installing net-tools for network monitoring...${NC}"
        
        if command -v apt-get &> /dev/null; then
            apt-get update && apt-get install -y net-tools
        elif command -v yum &> /dev/null; then
            yum install -y net-tools
        elif command -v dnf &> /dev/null; then
            dnf install -y net-tools
        fi
    fi
    
    if [ ${#missing_deps[@]} -ne 0 ]; then
        echo -e "${RED}Missing dependencies: ${missing_deps[*]}${NC}"
        echo -e "${YELLOW}Please install missing dependencies and try again.${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}✓ All dependencies satisfied${NC}"
}

# Install main monitor script
install_monitor() {
    echo -e "${BLUE}Installing TuxTech Monitor...${NC}"
    
    if [ ! -f "src/tuxtech-monitor.sh" ]; then
        echo -e "${RED}Error: src/tuxtech-monitor.sh not found!${NC}"
        echo -e "${YELLOW}Please run this script from the repository root directory.${NC}"
        exit 1
    fi
    
    # Copy main script
    cp src/tuxtech-monitor.sh "$INSTALL_DIR/tuxtech-monitor"
    chmod +x "$INSTALL_DIR/tuxtech-monitor"
    
    echo -e "${GREEN}✓ Monitor script installed to $INSTALL_DIR/tuxtech-monitor${NC}"
}

# Install SSH banner
install_banner() {
    echo -e "${BLUE}Installing SSH login banner...${NC}"
    
    read -p "Install SSH login banner? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        if [ -f "src/tuxtech-banner.sh" ]; then
            cp src/tuxtech-banner.sh "$PROFILE_DIR/"
            chmod +x "$PROFILE_DIR/tuxtech-banner.sh"
            echo -e "${GREEN}✓ SSH banner installed to $PROFILE_DIR/tuxtech-banner.sh${NC}"
        else
            echo -e "${YELLOW}Warning: src/tuxtech-banner.sh not found, skipping banner installation${NC}"
        fi
    else
        echo -e "${YELLOW}Skipping SSH banner installation${NC}"
    fi
}

# Create log file
create_log() {
    echo -e "${BLUE}Creating log file...${NC}"
    
    touch "$LOG_DIR/tuxtech_monitor.log"
    chmod 666 "$LOG_DIR/tuxtech_monitor.log"
    
    echo -e "${GREEN}✓ Log file created at $LOG_DIR/tuxtech_monitor.log${NC}"
}

# Create systemd service (optional)
create_service() {
    echo -e "${BLUE}Creating systemd service (optional)...${NC}"
    
    read -p "Create systemd service for automatic monitoring? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        cat > /etc/systemd/system/tuxtech-monitor.service << EOF
[Unit]
Description=TuxTech Server Monitor
After=network.target

[Service]
Type=simple
ExecStart=$INSTALL_DIR/tuxtech-monitor --realtime
Restart=always
User=root
StandardOutput=journal
StandardError=journal

[Install]
WantedBy=multi-user.target
EOF
        
        systemctl daemon-reload
        echo -e "${GREEN}✓ Systemd service created${NC}"
        echo -e "${CYAN}To enable automatic startup: ${BOLD}systemctl enable tuxtech-monitor${NC}"
        echo -e "${CYAN}To start the service: ${BOLD}systemctl start tuxtech-monitor${NC}"
    else
        echo -e "${YELLOW}Skipping systemd service creation${NC}"
    fi
}

# Create uninstall script link
create_uninstaller() {
    if [ -f "uninstall.sh" ]; then
        cp uninstall.sh "$INSTALL_DIR/tuxtech-uninstall"
        chmod +x "$INSTALL_DIR/tuxtech-uninstall"
        echo -e "${GREEN}✓ Uninstaller available: ${BOLD}tuxtech-uninstall${NC}"
    fi
}

# Main installation
main() {
    display_banner
    check_root
    check_dependencies
    
    echo -e "${GREEN}${BOLD}Starting TuxTech Monitor Installation${NC}\n"
    
    install_monitor
    install_banner
    create_log
    create_service
    create_uninstaller
    
    echo -e "\n${GREEN}${BOLD}════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}${BOLD}Installation completed successfully!${NC}"
    echo -e "${GREEN}${BOLD}════════════════════════════════════════════════════════════${NC}"
    
    echo -e "\n${CYAN}Usage:${NC}"
    echo -e "  ${BOLD}tuxtech-monitor${NC}           - Launch interactive menu"
    echo -e "  ${BOLD}tuxtech-monitor -r${NC}        - Start real-time monitoring"
    echo -e "  ${BOLD}tuxtech-monitor --help${NC}    - Show help"
    
    echo -e "\n${CYAN}To uninstall:${NC}"
    echo -e "  ${BOLD}sudo tuxtech-uninstall${NC}"
    
    echo -e "\n${GREEN}Thank you for using TuxTech Monitor!${NC}"
}

# Run installation
main