#!/bin/bash
set -e

mkdir -p /shared
touch /shared/file{1..5}

chmod 1777 /shared

chattr +i /shared/file3

echo "Issue Created.";
