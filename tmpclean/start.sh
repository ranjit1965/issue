#!/bin/bash

cat >/etc/cron.hourly/tmpclean <<EOF
#!/bin/bash
rm -rf /tmp/*
EOF

chmod +x /etc/cron.hourly/tmpclean
