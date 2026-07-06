#!/bin/bash

mkdir -p /training

touch /training/data.txt

setfacl -m u:student:rwx /training/data.txt

setfacl -m m:--- /training/data.txt

echo "Issue Created"
