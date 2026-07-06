#!/bin/bash
set -e

dnf install -y httpd

systemctl enable --now httpd

firewall-cmd --permanent --remove-service=http

firewall-cmd --reload

echo "Issue Created firewall httpd."
