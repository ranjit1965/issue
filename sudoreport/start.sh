#!/bin/bash
# Backup the real sudoers file
cp /etc/sudoers /etc/sudoers.swp
# Overwrite with invalid content (.swp file simulation)
echo "Sudo file content removed" > /etc/sudoers
echo "testing" > /root/testnew
# Fix file permissions
chmod 660 /etc/sudoers
echo "/etc/sudoers has been corrupted with .swp-like content."
echo "Try using any sudo command now — it will fail."


