#!/bin/bash

echo "Fixing httpd service..."

# Restore config
sudo mv /etc/httpd/conf/httpd.conf.bak /etc/httpd/conf/httpd.conf

# Start service
sudo systemctl restart httpd

# Enable on boot
sudo systemctl enable httpd

echo "httpd service fixed."
