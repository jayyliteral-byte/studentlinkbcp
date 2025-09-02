# StudentLink Deployment Guide for bcpstudentlink.online

## 🚀 **Your Domain Setup**
- **Domain**: `bcpstudentlink.online`
- **VPS**: Hostinger KVM1 (1 vCPU, 4GB RAM, 50GB NVMe, 4TB bandwidth)
- **Current Status**: Domain is configured in Hostinger DNS Manager

## 📋 **Step-by-Step Deployment**

### **Step 1: DNS Configuration**
In your Hostinger DNS Manager, add these A records:

```
Type: A
Name: @
Value: YOUR_VPS_IP_ADDRESS
TTL: 3600

Type: A
Name: api
Value: YOUR_VPS_IP_ADDRESS
TTL: 3600

Type: A
Name: portal
Value: YOUR_VPS_IP_ADDRESS
TTL: 3600
```

### **Step 2: VPS Setup**
Connect to your VPS and run these commands:

```bash
# Update system
apt update && apt upgrade -y

# Install required software
apt install -y nginx mysql-server redis-server php8.2-fpm php8.2-mysql php8.2-xml php8.2-mbstring php8.2-curl php8.2-zip php8.2-gd php8.2-bcmath php8.2-redis composer git

# Configure firewall
ufw allow 22
ufw allow 80
ufw allow 443
ufw enable
```

### **Step 3: Database Setup**
```bash
# Secure MySQL
mysql_secure_installation

# Create database
mysql -u root -p
```

```sql
CREATE DATABASE studentlink_db;
CREATE USER 'studentlink_user'@'localhost' IDENTIFIED BY 'your_secure_password';
GRANT ALL PRIVILEGES ON studentlink_db.* TO 'studentlink_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

### **Step 4: Deploy Application**
```bash
# Create project directory
mkdir -p /var/www/studentlink
cd /var/www/studentlink

# Clone your repository (replace with your actual repo URL)
git clone https://github.com/yourusername/studentlink-main.git .

# Set permissions
chown -R www-data:www-data /var/www/studentlink
chmod -R 755 /var/www/studentlink
```

### **Step 5: Backend API Setup**
```bash
cd /var/www/studentlink/backend

# Install dependencies
composer install --no-dev --optimize-autoloader

# Configure environment
cp .env.example .env
nano .env
```

Update `.env` with these values:
```env
APP_NAME="StudentLink API"
APP_ENV=production
APP_KEY=base64:YOUR_GENERATED_KEY
APP_DEBUG=false
APP_URL=https://api.bcpstudentlink.online

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=studentlink_db
DB_USERNAME=studentlink_user
DB_PASSWORD=your_secure_password

FIREBASE_PROJECT_ID=your_firebase_project_id
FIREBASE_PRIVATE_KEY_ID=your_firebase_private_key_id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYOUR_PRIVATE_KEY\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=your_firebase_client_email
FIREBASE_CLIENT_ID=your_firebase_client_id
FIREBASE_AUTH_URI=https://accounts.google.com/o/oauth2/auth
FIREBASE_TOKEN_URI=https://oauth2.googleapis.com/token
FIREBASE_AUTH_PROVIDER_X509_CERT_URL=https://www.googleapis.com/oauth2/v1/certs
FIREBASE_CLIENT_X509_CERT_URL=https://www.googleapis.com/robot/v1/metadata/x509/your_firebase_client_email

OPENAI_API_KEY=your_openai_api_key
DIALOGFLOW_PROJECT_ID=your_dialogflow_project_id
DIALOGFLOW_CLIENT_EMAIL=your_dialogflow_client_email
DIALOGFLOW_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYOUR_DIALOGFLOW_PRIVATE_KEY\n-----END PRIVATE KEY-----\n"
```

```bash
# Generate application key
php artisan key:generate

# Run migrations
php artisan migrate --force
php artisan db:seed --force

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache
```

### **Step 6: Web Portal Setup**
```bash
cd /var/www/studentlink/web-portal

# Install dependencies
composer install --no-dev --optimize-autoloader

# Configure environment
cp .env.example .env
nano .env
```

Update `.env` with these values:
```env
APP_NAME="StudentLink Portal"
APP_ENV=production
APP_KEY=base64:YOUR_GENERATED_KEY
APP_DEBUG=false
APP_URL=https://portal.bcpstudentlink.online

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=studentlink_db
DB_USERNAME=studentlink_user
DB_PASSWORD=your_secure_password

API_BASE_URL=https://api.bcpstudentlink.online
```

```bash
# Generate application key
php artisan key:generate

# Set permissions
chmod -R 775 storage
chmod -R 775 bootstrap/cache
```

### **Step 7: Nginx Configuration**

Create backend API configuration:
```bash
nano /etc/nginx/sites-available/studentlink-api
```

Add this configuration:
```nginx
server {
    listen 80;
    server_name api.bcpstudentlink.online;
    root /var/www/studentlink/backend/public;
    index index.php;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }
}
```

Create web portal configuration:
```bash
nano /etc/nginx/sites-available/studentlink-portal
```

Add this configuration:
```nginx
server {
    listen 80;
    server_name portal.bcpstudentlink.online;
    root /var/www/studentlink/web-portal/public;
    index index.php;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.2-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }
}
```

Enable sites:
```bash
ln -s /etc/nginx/sites-available/studentlink-api /etc/nginx/sites-enabled/
ln -s /etc/nginx/sites-available/studentlink-portal /etc/nginx/sites-enabled/
nginx -t
systemctl reload nginx
```

### **Step 8: SSL Certificate Setup**
```bash
# Install Certbot
apt install -y certbot python3-certbot-nginx

# Obtain SSL certificates
certbot --nginx -d api.bcpstudentlink.online
certbot --nginx -d portal.bcpstudentlink.online

# Set up auto-renewal
crontab -e
# Add this line:
0 12 * * * /usr/bin/certbot renew --quiet
```

### **Step 9: Mobile App Configuration**
Update your mobile app's `AppConfig` to use:
```dart
static const String baseUrl = 'https://api.bcpstudentlink.online';
```

### **Step 10: Testing**
Test your deployment:

```bash
# Test API endpoints
curl https://api.bcpstudentlink.online/api/departments
curl https://api.bcpstudentlink.online/api/concerns

# Test web portal
# Visit: https://portal.bcpstudentlink.online
```

## 🔧 **Quick Commands for Management**

### **Check Services**
```bash
systemctl status nginx
systemctl status php8.2-fpm
systemctl status mysql
systemctl status redis
```

### **View Logs**
```bash
tail -f /var/log/nginx/access.log
tail -f /var/log/nginx/error.log
tail -f /var/www/studentlink/backend/storage/logs/laravel.log
tail -f /var/www/studentlink/web-portal/storage/logs/laravel.log
```

### **Restart Services**
```bash
systemctl restart nginx
systemctl restart php8.2-fpm
systemctl restart mysql
systemctl restart redis
```

## 🚨 **Troubleshooting**

### **Common Issues:**
1. **502 Bad Gateway**: Check PHP-FPM status
2. **SSL Issues**: Verify certificate installation
3. **Database Connection**: Check MySQL service and credentials
4. **Permission Issues**: Verify file ownership and permissions

### **Useful Commands:**
```bash
# Check PHP-FPM pool status
systemctl status php8.2-fpm

# Test PHP configuration
php -v
php -m

# Check MySQL connection
mysql -u studentlink_user -p studentlink_db

# Test Redis connection
redis-cli ping
```

## 📊 **Performance Monitoring**

### **Resource Usage**
```bash
# Check CPU and memory usage
htop

# Check disk usage
df -h

# Check MySQL status
mysqladmin -u root -p status
```

### **Log Monitoring**
```bash
# Monitor application logs
tail -f /var/www/studentlink/backend/storage/logs/laravel.log

# Monitor Nginx logs
tail -f /var/log/nginx/access.log
tail -f /var/log/nginx/error.log
```

## 🔒 **Security Checklist**

- [ ] Firewall configured (ports 22, 80, 443 only)
- [ ] SSL certificates installed and auto-renewing
- [ ] Database secured with strong passwords
- [ ] File permissions set correctly
- [ ] Regular backups scheduled
- [ ] System updates automated

## 📱 **Final URLs**

After deployment, your system will be accessible at:
- **API**: https://api.bcpstudentlink.online
- **Web Portal**: https://portal.bcpstudentlink.online
- **Mobile App**: Configured to use the API

## 🎯 **Next Steps**

1. **Test all endpoints** to ensure they're working
2. **Update your mobile app** with the new API URL
3. **Set up monitoring** and alerts
4. **Schedule regular backups**
5. **Monitor performance** and scale if needed

---

**Ready to deploy?** Let me know if you need help with any specific step!
