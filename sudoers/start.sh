#!/bin/bash

echo "Setting up the problem..."

# Create user
useradd student1
echo "redhat" | passwd --stdin student1

# Backup sudoers file
cp /etc/sudoers /etc/sudoers.backup_lab

# Add incorrect sudo rule (syntax error)
echo "student1 ALL=(ALL) NOPASSWD ALL" >> /etc/sudoers

echo "Problem created successfully."
echo "student1 user created but sudo is broken."
