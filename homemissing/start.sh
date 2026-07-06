#!/bin/bash

set -e

cp /etc/default/useradd /etc/default/useradd.bak

sed -i 's/^CREATE_HOME.*/CREATE_HOME no/' /etc/default/useradd

echo "Issue created."
