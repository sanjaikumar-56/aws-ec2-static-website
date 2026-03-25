#!/bin/bash

echo "===== Shellkode Deployment Script ====="
echo "Started at: $(date)"
echo "Server: $(hostname)"
echo "User: $(whoami)"

echo ""
echo "Step 1 — Updating packages..."
sudo apt update -y > /dev/null 2>&1
echo "Done!"

echo ""
echo "Step 2 — Checking nginx status..."
if systemctl is-active --quiet nginx; then
    echo "nginx is running ✅"
else
    echo "nginx is not running — starting now..."
    sudo systemctl start nginx
fi

echo ""
echo "Step 3 — Checking website file..."
if [ -f /var/www/html/index.html ]; then
    echo "Website file exists ✅"
else
    echo "Website file missing!"
    exit 1
fi

echo ""
echo "Step 4 — Testing website..."
RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$RESPONSE" == "200" ]; then
    echo "Website responding with HTTP 200 ✅"
else
    echo "Website not responding! HTTP $RESPONSE"
    exit 1
fi

echo ""
echo "===== Deployment Complete! ====="
echo "Website is live at: http://$(curl -s http://169.254.169.254/latest/meta-data/public-ipv4)"
echo "Finished at: $(date)"
