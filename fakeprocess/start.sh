#!/bin/bash

echo "Creating suspicious process..."

# Create fake script
cat << 'EOF' > /tmp/backup_service.sh
#!/bin/bash
while true; do
    sleep 2
done
EOF

# Make executable
chmod +x /tmp/backup_service.sh

# Run in background with custom name
nohup bash -c "exec -a backup_service /tmp/backup_service.sh" >/dev/null 2>&1 &

echo "Problem created: Suspicious process 'backup_service' is running."
