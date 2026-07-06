
#!/bin/bash

echo "Starting CPU-intensive task..."

while true
do
    factor $((RANDOM * 1000000 + 1000000)) >/dev/null 2>&1
done &
