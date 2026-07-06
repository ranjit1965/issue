#!/bin/bash

set -e


firewall-cmd --permanent --remove-service=ssh

firewall-cmd --reload

echo "SSH blocked."

