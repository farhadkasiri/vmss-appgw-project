#!/bin/bash
set -ex

# Update package repo
apt-get update -y

# Install Apache
apt-get install -y apache2

# Enable and start service
systemctl enable apache2
systemctl start apache2

# Create test page
echo "<h1>Welcome to Apache VMSS</h1>" > /var/www/html/index.html
echo "<p>Hostname: $(hostname)</p>" >> /var/www/html/index.html
