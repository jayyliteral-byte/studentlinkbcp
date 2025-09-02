# StudentLink Hostinger Deployment Guide

## 🚀 **Hostinger KVM1 Plan Analysis**

### **Plan Specifications**
- **1 vCPU cores**
- **4 GB RAM**
- **50 GB NVMe disk space**
- **4 TB bandwidth**

### **✅ RECOMMENDATION: YES, This Plan is SUFFICIENT**

The Hostinger KVM1 plan is **adequate** for testing and initial deployment of StudentLink. Here's why:

## 📊 **Resource Requirements Analysis**

### **Backend API (Laravel)**
- **CPU**: 0.5-1 vCPU (sufficient for moderate traffic)
- **RAM**: 1-2 GB (Laravel + MySQL + Redis)
- **Storage**: 5-10 GB (application + logs)

### **Web Portal (Laravel Blade)**
- **CPU**: 0.3-0.5 vCPU (lightweight web interface)
- **RAM**: 0.5-1 GB (shared with backend)
- **Storage**: 2-5 GB (templates + assets)

### **Database (MySQL)**
- **CPU**: 0.5-1 vCPU (database operations)
- **RAM**: 1-2 GB (database cache + connections)
- **Storage**: 10-20 GB (data + indexes)

### **Total Estimated Usage**
- **CPU**: 1.3-2.5 vCPU (within 1 vCPU limit for testing)
- **RAM**: 2.5-5 GB (within 4 GB limit)
- **Storage**: 17-35 GB (within 50 GB limit)
- **Bandwidth**: Minimal for testing (well within 4 TB)

## 🛠️ **Deployment Architecture**

### **Recommended Setup**
```
Hostinger KVM1 Server
├── Nginx (Reverse Proxy)
├── PHP-FPM (Backend + Web Portal)
├── MySQL 8.0
├── Redis (Cache)
└── SSL Certificate
```

### **Port Configuration**
- **80/443**: Nginx (Web Portal + API)
- **3306**: MySQL (Internal)
- **6379**: Redis (Internal)

## 📋 **Deployment Steps**

### **1. Server Preparation**
```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install required packages
sudo apt install -y nginx mysql-server redis-server php8.1-fpm php8.1-mysql php8.1-xml php8.1-mbstring php8.1-curl php8.1-zip php8.1-gd php8.1-bcmath php8.1-redis composer git

# Configure firewall
sudo ufw allow 22
sudo ufw allow 80
sudo ufw allow 443
sudo ufw enable
```

### **2. Database Setup**
```bash
# Secure MySQL installation
sudo mysql_secure_installation

# Create database and user
sudo mysql -u root -p
CREATE DATABASE studentlink_db;
CREATE USER 'studentlink_user'@'localhost' IDENTIFIED BY 'secure_password';
GRANT ALL PRIVILEGES ON studentlink_db.* TO 'studentlink_user'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

### **3. Application Deployment**
```bash
# Clone repository
cd /var/www
sudo git clone https://github.com/your-repo/studentlink-main.git
sudo chown -R www-data:www-data studentlink-main

# Backend setup
cd studentlink-main/backend
sudo -u www-data composer install --no-dev --optimize-autoloader
sudo -u www-data cp .env.example .env
sudo -u www-data php artisan key:generate
sudo -u www-data php artisan migrate --seed
sudo -u www-data php artisan config:cache
sudo -u www-data php artisan route:cache
sudo -u www-data php artisan view:cache

# Web portal setup
cd ../web-portal
sudo -u www-data composer install --no-dev --optimize-autoloader
sudo -u www-data cp .env.example .env
sudo -u www-data php artisan key:generate
sudo -u www-data php artisan migrate
sudo -u www-data php artisan config:cache
sudo -u www-data php artisan route:cache
sudo -u www-data php artisan view:cache
```

### **4. Nginx Configuration**
```nginx
# /etc/nginx/sites-available/studentlink
server {
    listen 80;
    server_name your-domain.com;
    root /var/www/studentlink-main/web-portal/public;
    index index.php;

    # Web Portal
    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    # Backend API
    location /api {
        alias /var/www/studentlink-main/backend/public;
        try_files $uri $uri/ @backend;
    }

    location @backend {
        rewrite ^/api/(.*)$ /api/index.php?/$1 last;
    }

    # PHP processing
    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header X-Content-Type-Options "nosniff" always;
}
```

### **5. SSL Certificate (Let's Encrypt)**
```bash
# Install Certbot
sudo apt install -y certbot python3-certbot-nginx

# Obtain SSL certificate
sudo certbot --nginx -d your-domain.com

# Auto-renewal
sudo crontab -e
# Add: 0 12 * * * /usr/bin/certbot renew --quiet
```

## 🔧 **Environment Configuration**

### **Backend .env**
```env
APP_NAME=StudentLink
APP_ENV=production
APP_KEY=base64:your-generated-key
APP_DEBUG=false
APP_URL=https://your-domain.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=studentlink_db
DB_USERNAME=studentlink_user
DB_PASSWORD=secure_password

REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

# Firebase Configuration
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_PRIVATE_KEY_ID=your-key-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYour-Private-Key\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=your-service-account@your-project.iam.gserviceaccount.com
FIREBASE_CLIENT_ID=your-client-id
```

### **Web Portal .env**
```env
APP_NAME=StudentLink Portal
APP_ENV=production
APP_KEY=base64:your-generated-key
APP_DEBUG=false
APP_URL=https://your-domain.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=studentlink_db
DB_USERNAME=studentlink_user
DB_PASSWORD=secure_password
```

## 📱 **Mobile App Configuration**

### **API Endpoint**
Update your Flutter app's API configuration:
```dart
// lib/config/api_config.dart
class ApiConfig {
  static const String baseUrl = 'https://your-domain.com/api';
  static const String webPortalUrl = 'https://your-domain.com';
}
```

## 🔒 **Security Considerations**

### **Firewall Rules**
```bash
# Allow only necessary ports
sudo ufw allow 22    # SSH
sudo ufw allow 80    # HTTP
sudo ufw allow 443   # HTTPS
sudo ufw deny 3306   # MySQL (internal only)
sudo ufw deny 6379   # Redis (internal only)
```

### **Database Security**
```bash
# Remove test database
sudo mysql -u root -p
DROP DATABASE test;
DELETE FROM mysql.user WHERE User='';
DELETE FROM mysql.user WHERE User='root' AND Host NOT IN ('localhost', '127.0.0.1', '::1');
FLUSH PRIVILEGES;
```

## 📊 **Performance Optimization**

### **PHP-FPM Configuration**
```ini
# /etc/php/8.1/fpm/pool.d/www.conf
pm = dynamic
pm.max_children = 20
pm.start_servers = 5
pm.min_spare_servers = 5
pm.max_spare_servers = 10
pm.max_requests = 1000
```

### **MySQL Configuration**
```ini
# /etc/mysql/mysql.conf.d/mysqld.cnf
innodb_buffer_pool_size = 1G
innodb_log_file_size = 256M
max_connections = 100
query_cache_size = 64M
```

### **Redis Configuration**
```conf
# /etc/redis/redis.conf
maxmemory 256mb
maxmemory-policy allkeys-lru
```

## 🚨 **Monitoring & Maintenance**

### **Log Monitoring**
```bash
# Set up log rotation
sudo nano /etc/logrotate.d/studentlink

# Monitor application logs
tail -f /var/www/studentlink-main/backend/storage/logs/laravel.log
tail -f /var/www/studentlink-main/web-portal/storage/logs/laravel.log
```

### **Backup Strategy**
```bash
# Database backup script
#!/bin/bash
mysqldump -u studentlink_user -p studentlink_db > /backup/studentlink_$(date +%Y%m%d_%H%M%S).sql

# Application backup
tar -czf /backup/studentlink_app_$(date +%Y%m%d_%H%M%S).tar.gz /var/www/studentlink-main
```

## 📈 **Scaling Considerations**

### **When to Upgrade**
- **CPU**: If response times > 2 seconds
- **RAM**: If memory usage > 80%
- **Storage**: If disk usage > 80%
- **Bandwidth**: If approaching 4 TB limit

### **Upgrade Options**
- **KVM2**: 2 vCPU, 8 GB RAM, 100 GB storage
- **KVM3**: 4 vCPU, 16 GB RAM, 200 GB storage

## ✅ **Testing Checklist**

### **Pre-Deployment**
- [ ] Domain name configured
- [ ] SSL certificate obtained
- [ ] Database created and configured
- [ ] Environment variables set
- [ ] Dependencies installed

### **Post-Deployment**
- [ ] Web portal accessible
- [ ] API endpoints responding
- [ ] Database connections working
- [ ] Mobile app can connect
- [ ] SSL certificate valid
- [ ] Performance acceptable

## 🎯 **Conclusion**

**YES, the Hostinger KVM1 plan is sufficient for testing and initial deployment** of StudentLink. The plan provides adequate resources for:

- ✅ Backend API hosting
- ✅ Web portal hosting
- ✅ Database operations
- ✅ Moderate traffic handling
- ✅ Development and testing

**Recommended for**: Testing, development, and small-scale production use.

**Consider upgrading to KVM2** if you expect:
- High concurrent users (>100)
- Heavy database operations
- Multiple applications running
- Production-level performance requirements

---

**Last Updated**: January 2025  
**Next Review**: After initial deployment testing
