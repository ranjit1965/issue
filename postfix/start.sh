#!/bin/bash

# Update system packages (optional but recommended)
sudo dnf update -y

# Install Postfix
sudo dnf install -y postfix

# Remove Sendmail if it's installed to avoid conflicts
sudo dnf remove -y sendmail

# Set Postfix as the default Mail Transfer Agent
sudo alternatives --set mta /usr/sbin/sendmail.postfix

# Enable and start the Postfix service
sudo systemctl enable --now postfix

# Allow SMTP traffic through the firewall (if firewallD is active)
sudo firewall-cmd --zone=public --add-service=smtp --permanent
sudo firewall-cmd --reload
systemctl mask postfix

echo "Postfix installation and basic setup complete."

