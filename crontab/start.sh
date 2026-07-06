#!/bin/bash

set -e

cat >/etc/cron.d/backup <<EOF
0 25 * * * root touch /tmp/backup.done
EOF

systemctl restart crond

echo "Issue Created."
