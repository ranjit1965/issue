#!/bin/bash

set -e

useradd trainee 2>/dev/null || true
echo "Redhat@123" | passwd --stdin trainee

chmod 500 /home/trainee

echo "Issue created."
