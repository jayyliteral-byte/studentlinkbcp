#!/bin/bash

# StudentLink Deployment Script for bcpstudentlink.online
# This script automates the deployment process to your Hostinger KVM1 VPS

set -e  # Exit on any error

echo "🚀 Starting StudentLink Deployment to bcpstudentlink.online"
echo "=================================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
if [ "$EUID" -ne 0 ]; then
    print_error "Please run this script as root (use sudo)"
    exit 1
fi

# Get VPS IP address
print_status "Getting VPS IP address..."
VPS_IP=$(curl -s ifconfig.me)
print_success "VPS IP: $VPS_IP"

# Update system
print_status "Updating system packages..."
apt update && apt upgrade -y
print_success "System updated successfully"

# Install required software
print_status "Installing required software..."
apt install -y nginx mysql-server redis-server php8.2-fpm php8.2-mysql php8.2-xml php8.2-mbstring php8.2-curl php8.2-zip php8.2-gd php8.2-bcmath php8.2-redis composer git curl
print_success "Software installed successfully"

# Configure firewall
print_status "Configuring firewall..."
ufw allow 22
ufw allow 80
ufw allow 443
ufw --force enable
print_success "Firewall configured"

# Secure MySQL installation
print_status "Securing MySQL installation..."
mysql_secure_installation <<EOF

y
your_secure_mysql_password
your_secure_mysql_password
y
y
y
y
EOF
print_success "MySQL secured"

# Create database and user
print_status "Creating database and user..."
mysql -u root -p <<EOF
CREATE DATABASE IF NOT EXISTS studentlink_db;
CREATE USER IF NOT EXISTS 'studentlink_user'@'localhost' IDENTIFIED BY 'your_secure_password';
GRANT ALL PRIVILEGES ON studentlink_db.* TO 'studentlink_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;
EOF
print_success "Database and user created"

# Create project directory
print_status "Creating project directory..."
mkdir -p /var/www/studentlink
cd /var/www/studentlink
print_success "Project directory created"

# Clone repository (you'll need to replace this with your actual repo URL)
print_status "Cloning repository..."
if [ ! -d ".git" ]; then
    git clone https://github.com/yourusername/studentlink-main.git .
else
    git pull origin main
fi
print_success "Repository cloned/updated"

# Set permissions
print_status "Setting permissions..."
chown -R www-data:www-data /var/www/studentlink
chmod -R 755 /var/www/studentlink
print_success "Permissions set"

# Backend setup
print_status "Setting up backend..."
cd /var/www/studentlink/backend

# Install dependencies
composer install --no-dev --optimize-autoloader

# Configure environment
if [ ! -f ".env" ]; then
    cp .env.example .env
fi

# Generate application key
php artisan key:generate

# Run migrations
php artisan migrate --force
php artisan db:seed --force

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

print_success "Backend setup completed"

# Web portal setup
print_status "Setting up web portal..."
cd /var/www/studentlink/web-portal

# Install dependencies
composer install --no-dev --optimize-autoloader

# Configure environment
if [ ! -f ".env" ]; then
    cp .env.example .env
fi

# Generate application key
php artisan key:generate

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache

print_success "Web portal setup completed"

# Create Nginx configurations
print_status "Creating Nginx configurations..."

# Backend API configuration
cat > /etc/nginx/sites-available/studentlink-api <<EOF
server {
    listen 80;
    server_name api.bcpstudentlink.online;
    root /var/www/studentlink/backend/public;
    index index.php;

    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME \$realpath_root\$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }
}
EOF

# Web portal configuration
cat > /etc/nginx/sites-available/studentlink-portal <<EOF
server {
    listen 80;
    server_name portal.bcpstudentlink.online;
    root /var/www/studentlink/web-portal/public;
    index index.php;

    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME \$realpath_root\$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }
}
EOF

# Enable sites
ln -sf /etc/nginx/sites-available/studentlink-api /etc/nginx/sites-enabled/
ln -sf /etc/nginx/sites-available/studentlink-portal /etc/nginx/sites-enabled/

# Test Nginx configuration
nginx -t
systemctl reload nginx

print_success "Nginx configurations created and enabled"

# Install Certbot for SSL
print_status "Installing Certbot for SSL certificates..."
apt install -y certbot python3-certbot-nginx

# Obtain SSL certificates
print_status "Obtaining SSL certificates..."
certbot --nginx -d api.bcpstudentlink.online --non-interactive --agree-tos --email your-email@example.com
certbot --nginx -d portal.bcpstudentlink.online --non-interactive --agree-tos --email your-email@example.com

# Set up auto-renewal
(crontab -l 2>/dev/null; echo "0 12 * * * /usr/bin/certbot renew --quiet") | crontab -

print_success "SSL certificates installed and auto-renewal configured"

# Start and enable services
print_status "Starting and enabling services..."
systemctl start nginx
systemctl enable nginx
systemctl start php8.2-fpm
systemctl enable php8.2-fpm
systemctl start mysql
systemctl enable mysql
systemctl start redis-server
systemctl enable redis-server

print_success "Services started and enabled"

# Test deployment
print_status "Testing deployment..."

# Test API endpoint
if curl -s -o /dev/null -w "%{http_code}" https://api.bcpstudentlink.online/api/departments | grep -q "200"; then
    print_success "API endpoint is working"
else
    print_warning "API endpoint test failed - check configuration"
fi

# Test web portal
if curl -s -o /dev/null -w "%{http_code}" https://portal.bcpstudentlink.online | grep -q "200"; then
    print_success "Web portal is working"
else
    print_warning "Web portal test failed - check configuration"
fi

# Create backup script
print_status "Creating backup script..."
cat > /usr/local/bin/studentlink-backup.sh <<EOF
#!/bin/bash
# StudentLink Backup Script

BACKUP_DIR="/backup"
DATE=\$(date +%Y%m%d_%H%M%S)

# Create backup directory
mkdir -p \$BACKUP_DIR

# Database backup
mysqldump -u studentlink_user -p studentlink_db > \$BACKUP_DIR/studentlink_db_\$DATE.sql

# Application backup
tar -czf \$BACKUP_DIR/studentlink_app_\$DATE.tar.gz /var/www/studentlink

# Keep only last 7 days of backups
find \$BACKUP_DIR -name "studentlink_*" -mtime +7 -delete

echo "Backup completed: \$DATE"
EOF

chmod +x /usr/local/bin/studentlink-backup.sh

# Set up daily backup
(crontab -l 2>/dev/null; echo "0 2 * * * /usr/local/bin/studentlink-backup.sh") | crontab -

print_success "Backup script created and scheduled"

# Final status
echo ""
echo "🎉 Deployment Completed Successfully!"
echo "=================================================="
echo "Your StudentLink system is now deployed at:"
echo "  • API: https://api.bcpstudentlink.online"
echo "  • Web Portal: https://portal.bcpstudentlink.online"
echo "  • VPS IP: $VPS_IP"
echo ""
echo "Next steps:"
echo "1. Update your mobile app's API URL to: https://api.bcpstudentlink.online"
echo "2. Test all endpoints to ensure they're working"
echo "3. Set up monitoring and alerts"
echo "4. Configure your Firebase project with the new domain"
echo ""
echo "Important files to configure:"
echo "  • /var/www/studentlink/backend/.env"
echo "  • /var/www/studentlink/web-portal/.env"
echo ""
echo "Useful commands:"
echo "  • Check logs: tail -f /var/log/nginx/error.log"
echo "  • Restart services: systemctl restart nginx php8.2-fpm mysql"
echo "  • Run backup: /usr/local/bin/studentlink-backup.sh"
echo ""
print_success "Deployment script completed!"
