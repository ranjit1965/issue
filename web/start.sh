#!/bin/bash
# Script: wipe_httpd.sh
# Purpose: Completely remove Apache httpd and its configs on RHEL

set -e  # Exit immediately if a command fails

echo "=== Stopping Apache if running ==="
sudo systemctl stop httpd || true
sudo systemctl disable httpd || true

echo "=== Removing httpd and related packages ==="
sudo dnf remove -y httpd httpd-tools mod_ssl mod_fcgid mod_wsgi

echo "=== Removing Apache configuration directories ==="
sudo rm -rf /etc/httpd

echo "=== Removing log files and runtime files ==="
sudo rm -rf /var/log/httpd
sudo rm -rf /var/run/httpd
sudo rm -rf /var/cache/httpd
sudo rm -rf /custom
echo "=== Removing web content directories ==="
sudo rm -rf /var/www

echo "=== Cleaning unused dependencies ==="
sudo dnf autoremove -y

echo "=== Apache httpd has been completely wiped from this system ==="

