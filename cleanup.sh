#!/bin/bash

# cleanup.sh - Remove Netdata agent and clean up system

set -e

echo "Stopping Netdata service..."
sudo systemctl stop netdata || true
sudo systemctl disable netdata || true

echo "Removing Netdata files..."
# Default installation directories
sudo rm -rf /usr/lib/netdata
sudo rm -rf /etc/netdata
sudo rm -rf /var/cache/netdata
sudo rm -rf /var/log/netdata
sudo rm -rf /opt/netdata
sudo rm -rf /var/lib/netdata
sudo rm -rf /usr/sbin/netdata
sudo rm -rf /usr/bin/netdata

# Remove systemd service file
sudo rm -f /etc/systemd/system/netdata.service
sudo systemctl daemon-reload

# Optionally remove user 'netdata'
sudo userdel -r netdata || true

echo "Cleaning up residual packages..."
# Debian/Ubuntu
if [ -f /etc/debian_version ]; then
    sudo apt autoremove -y
fi

# RedHat/CentOS/Fedora
if [ -f /etc/redhat-release ]; then
    sudo yum autoremove -y || sudo dnf autoremove -y
fi

echo "Netdata cleanup completed!"
