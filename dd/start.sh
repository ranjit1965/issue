 #!/bin/bash
    echo "Starting disk I/O-intensive task..."
    while true; do
        # Create and delete large temporary files
        dd if=/dev/urandom of=/tmp/large_file bs=1M count=100 > /dev/null 2>&1
        rm /tmp/large_file
    done &

