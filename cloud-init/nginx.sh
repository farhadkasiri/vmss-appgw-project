#!/bin/bash
set -ex

apt-get update -y
apt-get install -y nginx

systemctl enable nginx
systemctl start nginx

echo "<h1>Welcome to Nginx VMSS</h1>" > /var/www/html/index.html
echo "<p>Hostname: $(hostname)</p>" >> /var/www/html/index.html
