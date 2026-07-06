echo "===== Port Conflict Issue ====="

dnf install -y nginx

systemctl enable nginx


# " Start a background process using port 80 "
nohup python3 -m http.server 80 >/tmp/fakeweb.log 2>&1 &

sleep 3

echo "Trying to start nginx..."

systemctl start nginx

echo ""
echo "port 80 is already running"


