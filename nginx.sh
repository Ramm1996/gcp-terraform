#!/bin/bash
# Install Nginx
sudo apt update -y
sudo apt install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx

# Capture current IST for 2026
CURRENT_IST=$(TZ='Asia/Kolkata' date "+%Y-%m-%d %H:%M:%S %Z")

# Create the HTML page
cat <<EOF | sudo tee /var/www/html/index.html
<!DOCTYPE html>
<html>
<head>
    <title>Welcome</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 50px; }
        h1 { color: #333; }
        p { font-size: 1.5em; color: #555; }
    </style>
</head>
<body>
    <h1>welcome RAMAN</h1>
    <p>Current IST: $CURRENT_IST</p>
</body>
</html>
EOF
