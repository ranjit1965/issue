#!/bin/bash

echo "Starting continuous ping test..."

while true
do
    ping -c 5 c
    sleep 1
done &

