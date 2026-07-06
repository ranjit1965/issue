#!/bin/bash

cat >/usr/local/bin/watchdog.sh <<EOF
#!/bin/bash

while true
do
pgrep sleep >/dev/null || sleep 99999 &
sleep 5
done
EOF

chmod +x /usr/local/bin/watchdog.sh

nohup /usr/local/bin/watchdog.sh >/dev/null 2>&1 &
