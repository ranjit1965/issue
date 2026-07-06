#!/bin/bash


if id student1 &>/dev/null; then
    echo "User already exists"
else
    useradd -m student1
    echo "User created"
fi

chage -d 0 student1
echo "Issue created: password expired"

