#!/bin/bash
systemctl stop crond
systemctl disable crond
echo "Issue created: cron stopped"

