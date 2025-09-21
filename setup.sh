#!/bin/bash

# setup.sh - Install Netdata on Linux (Debian/Ubuntu & RHEL/CentOS/Fedora)

set -e

echo "Starting Netdata installation..."

# Detect OS
if [ -f /etc/debian_version ]; then
    OS="debian"
elif [ -f /etc/redhat-release ]; then
    OS="redhat"
else
    echo "Unsupported Linux distro."
    exit 1
fi

# Update system
echo "Updating system packages..."
if [ "$OS" = "debian" ]; then
    sudo apt update && sudo apt upgrade -y
elif [ "$OS" = "redhat" ]; then
    sudo yum update -y || sudo dnf update -y
fi

# Install dependencies
echo "Installing dependencies..."
if [ "$OS" = "debian" ]; then
    sudo apt install -y zlib1g-dev uuid-dev libmnl-dev gcc make git autoconf autogen automake pkg-config curl \
    python3 python3-mysqldb python3-psutil python3-pip
elif [ "$OS" = "redhat" ]; then
    sudo yum install -y zlib-devel libuuid-devel libmnl-devel gcc make git autoconf automake pkgconfig curl \
    python3 python3-devel python3-pip || \
    sudo dnf install -y zlib-devel libuuid-devel libmnl-devel gcc make git autoconf automake pkgconfig curl \
    python3 python3-devel python3-pip
fi

# Clone Netdata repo
echo "Cloning Netdata repository..."
git clone https://github.com/netdata/netdata.git --depth=100
cd netdata

# Install Netdata
echo "Running Netdata installer..."
sudo ./netdata-installer.sh --disable-telemetry

# Start Netdata
echo "Enabling and starting Netdata service..."
sudo systemctl enable netdata
sudo systemctl start netdata

echo "Netdata installation completed!"
echo "Access your dashboard at: http://<your-server-ip>:19999"

