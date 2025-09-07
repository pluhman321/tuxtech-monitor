#!/bin/bash

# TuxTech Monitor Uninstall Script

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Uninstalling TuxTech Monitor...${NC}"

# Remove main script
if [ -f "/usr/local/bin/tuxtech-monitor" ]; then
    rm /usr/local/bin/tuxtech-monitor
    echo -e "${GREEN}✓ Removed monitor script${NC}"
fi

# Remove SSH banner
if [ -f "/etc/profile.d/tuxtech-banner.sh" ]; then
    rm /etc/profile.d/tuxtech-banner.sh
    echo -e "${GREEN}✓ Removed SSH banner${NC}"
fi

# Remove systemd service if exists
if [ -f "/etc/systemd/system/tuxtech-monitor.service" ]; then
    systemctl stop tuxtech-monitor 2>/dev/null
    systemctl disable tuxtech-monitor 2>/dev/null
    rm /etc/systemd/system/tuxtech-monitor.service
    systemctl daemon-reload
    echo -e "${GREEN}✓ Removed systemd service${NC}"
fi

# Ask about log file
read -p "Remove log file? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    rm -f /var/log/tuxtech_monitor.log
    echo -e "${GREEN}✓ Removed log file${NC}"
fi

# Remove uninstaller
rm -f /usr/local/bin/tuxtech-uninstall

echo -e "${GREEN}TuxTech Monitor uninstalled successfully!${NC}"