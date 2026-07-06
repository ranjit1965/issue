#!/bin/bash

echo "Creating login problem..."

#create user
useradd sample

# Set password
echo "redhat" | passwd --stdin student1

# Disable login shell
usermod -s /sbin/nologin sample

echo "Problem created successfully."
echo "User sample cannot login."
