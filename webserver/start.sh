#!/bin/bash

echo "Setting up broken Apache (httpd) service..."

# Install Apache
sudo dnf install -y httpd

# Backup config
sudo cp /etc/httpd/conf/httpd.conf /etc/httpd/conf/httpd.conf.bak

# Introduce error
echo "InvalidDirective ON" | sudo tee -a /etc/httpd/conf/httpd.conf

# Try to restart (will fail)
sudo systemctl restart httpd

echo "Problem created: httpd service is broken."
