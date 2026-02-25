#!/bin/bash

# Zeal Haven Deployment Script
echo "Starting Zeal Haven deployment..."

# Create production directory
mkdir -p /opt/zeal-haven
cp -r public /opt/zeal-haven/
cp server.js /opt/zeal-haven/
cp package.json /opt/zeal-haven/

# Install production dependencies
cd /opt/zeal-haven
npm install --production

# Create systemd service
cat << EOF > /etc/systemd/system/zeal-haven.service
[Unit]
Description=Zeal Haven Web Server
After=network.target

[Service]
User=ridzeal
WorkingDirectory=/opt/zeal-haven
ExecStart=/usr/bin/node server.js
Restart=always
Environment=PORT=80

[Install]
WantedBy=multi-user.target
EOF

# Reload systemd and start service
systemctl daemon-reload
systemctl start zeal-haven
systemctl enable zeal-haven

echo "Zeal Haven deployed successfully!"
echo "Access at: http://localhost"