#!/bin/bash

# Install Apache
echo "Installing Apache HTTP Server..."
sudo yum install -y httpd

# Configure Firewall
echo "Configuring Firewall..."
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=https
sudo firewall-cmd --reload



echo "<h1> HELLO WORLD </h1>" > /var/www/html/index.html 
chcon -t admin_home_t  /var/www/html/index.html

# Enable and Start Apache
echo "Enabling and starting Apache service..."
sudo systemctl enable httpd
sudo systemctl start httpd

# Restart Apache
echo "Restarting Apache service..."
sudo systemctl stop httpd

echo "Apache configuration complete."

systemctl mask httpd

