#!/bin/bash

if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi




touch /shared/data.txt
chown root:root /shared/data.txt
chmod 600 /shared/data.txt

echo "Issue created: ownership problem"

