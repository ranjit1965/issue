#!/bin/bash

echo "Fixing suspicious process..."

# Find process
PID=$(pgrep -f backup_service)

if [ -n "$PID" ]; then
    kill -9 $PID
    echo "Process killed."
else
    echo "Process not found."
fi

# Remove script
rm -f /tmp/backup_service.sh

echo "Cleanup completed."
