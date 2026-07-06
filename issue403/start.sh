#!/bin/bash
dnf install httpd -y 


mkdir -p /web

echo "RHCSA Lab" > /web/index.html

chcon -t default_t /web/index.html

restorecon -R /var/www/html

echo "SELinux issue created."
