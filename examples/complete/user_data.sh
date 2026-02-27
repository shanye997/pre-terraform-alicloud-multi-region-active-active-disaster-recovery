#!/bin/bash
# Simple initialization script for complete example

# Update system
apt-get update

# Create log directory
mkdir -p /var/log/app

# Log initialization
echo "$(date): Instance ${hostname_prefix} initialization started" >> /var/log/app/init.log

# Install basic tools
apt-get install -y curl wget htop

# Configure hostname
hostnamectl set-hostname ${hostname_prefix}-$(hostname -I | awk '{print $1}' | tr '.' '-')

# Create a simple web page
mkdir -p /var/www/html
cat > /var/www/html/index.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Complete Example Instance</title>
</head>
<body>
    <h1>Hello from ${hostname_prefix}!</h1>
    <p>Instance initialized at: $(date)</p>
    <p>Private IP: $(hostname -I)</p>
</body>
</html>
EOF

# Install and start nginx
apt-get install -y nginx
systemctl enable nginx
systemctl start nginx

# Configure nginx to serve our page
cp /var/www/html/index.html /var/www/html/index.nginx-debian.html

# Log completion
echo "$(date): Instance ${hostname_prefix} initialization completed" >> /var/log/app/init.log

# Set proper permissions
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html