#!/bin/bash
# ====================================
# RHEL Apache Blank Page Problem Script
# ====================================
# This script will:
# 1. Install Apache (httpd)
# 2. Create an empty docroot
# 3. Configure Apache to use it
# 4. Start Apache
# 5. When accessed, browser shows a blank page
# ====================================

set -e

echo "=== Installing Apache (httpd) ==="
sudo dnf install -y httpd

echo "=== Enabling and starting Apache ==="
sudo systemctl enable --now httpd

echo "=== Creating empty custom document root ==="
sudo mkdir -p /var/www/blanksite
sudo chown -R apache:apache /var/www/blanksite

echo "=== Configuring Apache VirtualHost ==="
sudo tee /etc/httpd/conf.d/blanksite.conf > /dev/null <<EOF
<VirtualHost *:80>
    ServerName blanksite.local
    DocumentRoot /var/www/blanksite

    <Directory /var/www/blanksite>
        AllowOverride None
        Require all granted
    </Directory>

    ErrorLog /var/log/httpd/blank_error.log
    CustomLog /var/log/httpd/blank_access.log combined
</VirtualHost>
EOF

echo "=== Restarting Apache to apply config ==="
sudo systemctl restart httpd

echo "=== Problem Created ==="
echo "Apache is running but serving from an empty directory."
echo "Try in browser: curl -v  http://<server_ip>/"
echo "Result: You’ll see a blank page."
echo "Now troubleshoot whether it’s a service issue, firewall issue, or config issue!"



