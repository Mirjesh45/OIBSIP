
#!/bin/bash

# OIBSIP Security Analyst Internship
# Task 2: Basic Firewall Configuration using UFW

set -e

# Check root permissions
if [ "$EUID" -ne 0 ]; then
    echo "Please run this script using sudo."
    exit 1
fi

echo "Starting UFW Firewall Configuration..."

# Set default policies
ufw default deny incoming
ufw default allow outgoing

# Allow SSH
ufw allow 22/tcp

# Deny HTTP
ufw deny 80/tcp

# Allow HTTPS
ufw allow 443/tcp

# Deny MySQL
ufw deny 3306/tcp

# Enable firewall
ufw --force enable

# Display firewall status
ufw status verbose

echo "Firewall configuration completed!"
