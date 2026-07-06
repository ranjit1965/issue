
#!/bin/bash

echo "Breaking DNS configuration..."

cp /etc/resolv.conf /etc/resolv.conf.bak

echo "nameserver 0.0.0.0" > /etc/resolv.conf

echo "DNS broken successfully."

