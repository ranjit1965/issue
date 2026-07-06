#!/bin/bash

nmcli connection modify eth0 ipv4.addresses 192.168.1.50/32
nmcli connection up eth0
echo "Issue created: wrong subnet mask"

