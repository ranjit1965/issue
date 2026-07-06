#!/bin/bash

echo "Fixing sudo configuration..."

# Restore backup
cp /etc/sudoers.backup_lab /etc/sudoers
sed -i '/^student1/d' /etc/sudoers
# Add correct sudo rule
echo "student1 ALL=(ALL) ALL" >> /etc/sudoers

# Correct permissions
chmod 440 /etc/sudoers

echo "Sudo configuration restored successfully."
