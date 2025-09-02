# StudentLink Deployment Checklist

## 🚀 **Pre-Deployment Checklist**

### **Code Quality & Testing**
- [ ] All unit tests pass (Flutter, Laravel)
- [ ] All integration tests pass
- [ ] All feature tests pass
- [ ] Code coverage meets requirements (90%+ unit, 80%+ feature)
- [ ] No linting errors or warnings
- [ ] Security scan completed (OWASP ZAP, Trivy)
- [ ] Performance tests completed
- [ ] Manual testing on target devices completed
- [ ] Cross-browser testing completed (web portal)

### **Environment Configuration**
- [ ] Production environment variables configured
- [ ] Database credentials updated
- [ ] Firebase configuration updated
- [ ] Redis configuration updated
- [ ] File storage configuration updated
- [ ] Email service configuration updated
- [ ] Push notification service configured
- [ ] SSL certificates installed
- [ ] Domain DNS configured

### **Database & Migrations**
- [ ] Database migrations reviewed and tested
- [ ] Database seeders tested
- [ ] Database backup created
- [ ] Database indexes optimized
- [ ] Database performance tested
- [ ] Data migration scripts tested (if applicable)

### **Security & Compliance**
- [ ] Environment variables secured
- [ ] API rate limiting configured
- [ ] CORS settings configured
- [ ] Input validation implemented
- [ ] SQL injection prevention verified
- [ ] XSS protection implemented
- [ ] CSRF protection enabled
- [ ] File upload security implemented
- [ ] Authentication/authorization tested
- [ ] GDPR compliance verified (if applicable)

---

## 🏗️ **Infrastructure Setup**

### **Server Requirements (Hostinger KVM1)**
- [ ] **CPU**: 1 vCPU core
- [ ] **RAM**: 4 GB
- [ ] **Storage**: 50 GB NVMe SSD
- [ ] **Bandwidth**: 4 TB
- [ ] **OS**: Ubuntu 20.04 LTS or 22.04 LTS
- [ ] **Network**: Public IP configured
- [ ] **Firewall**: UFW configured with necessary ports

### **Software Installation**
- [ ] **Web Server**: Nginx installed and configured
- [ ] **PHP**: PHP 8.1+ with required extensions
- [ ] **Database**: MySQL 8.0+ installed and configured
- [ ] **Cache**: Redis installed and configured
- [ ] **SSL**: Let's Encrypt SSL certificate installed
- [ ] **Composer**: PHP Composer installed
- [ ] **Node.js**: Node.js 18+ installed (for build tools)
- [ ] **Git**: Git installed and configured

### **Directory Structure**
```
/var/www/studentlink/
├── backend/          # Laravel API
├── web-portal/       # Laravel Blade Portal
├── mobile/           # Flutter App (for builds)
├── shared/           # Shared components
├── logs/             # Application logs
├── storage/          # File storage
└── backups/          # Database backups
```

---

## 🔧 **Backend Deployment**

### **Laravel API Setup**
- [ ] Clone repository to server
- [ ] Install Composer dependencies
- [ ] Copy `.env.example` to `.env`
- [ ] Configure production environment variables
- [ ] Generate application key (`php artisan key:generate`)
- [ ] Run database migrations (`php artisan migrate`)
- [ ] Run database seeders (`php artisan db:seed`)
- [ ] Set proper file permissions
- [ ] Configure storage link (`php artisan storage:link`)
- [ ] Clear and cache configuration (`php artisan config:cache`)
- [ ] Clear and cache routes (`php artisan route:cache`)
- [ ] Clear and cache views (`php artisan view:cache`)

### **Environment Variables (Backend)**
```env
APP_NAME="StudentLink API"
APP_ENV=production
APP_KEY=base64:your-generated-key
APP_DEBUG=false
APP_URL=https://api.your-domain.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=studentlink_production
DB_USERNAME=studentlink_user
DB_PASSWORD=secure-password

REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

FIREBASE_PROJECT_ID=your-project-id
FIREBASE_PRIVATE_KEY_ID=your-private-key-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xxx@your-project.iam.gserviceaccount.com
FIREBASE_CLIENT_ID=your-client-id
FIREBASE_AUTH_URI=https://accounts.google.com/o/oauth2/auth
FIREBASE_TOKEN_URI=https://oauth2.googleapis.com/token
FIREBASE_AUTH_PROVIDER_X509_CERT_URL=https://www.googleapis.com/oauth2/v1/certs
FIREBASE_CLIENT_X509_CERT_URL=https://www.googleapis.com/robot/v1/metadata/x509/firebase-adminsdk-xxx%40your-project.iam.gserviceaccount.com

PUSHER_APP_ID=your-pusher-app-id
PUSHER_APP_KEY=your-pusher-key
PUSHER_APP_SECRET=your-pusher-secret
PUSHER_APP_CLUSTER=your-pusher-cluster

MAIL_MAILER=smtp
MAIL_HOST=smtp.gmail.com
MAIL_PORT=587
MAIL_USERNAME=your-email@gmail.com
MAIL_PASSWORD=your-app-password
MAIL_ENCRYPTION=tls
MAIL_FROM_ADDRESS=noreply@your-domain.com
MAIL_FROM_NAME="StudentLink"
```

### **Nginx Configuration (Backend)**
```nginx
# /etc/nginx/sites-available/studentlink-api
server {
    listen 80;
    server_name api.your-domain.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name api.your-domain.com;
    root /var/www/studentlink/backend/public;
    index index.php;

    ssl_certificate /etc/letsencrypt/live/api.your-domain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/api.your-domain.com/privkey.pem;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header Referrer-Policy "no-referrer-when-downgrade" always;
    add_header Content-Security-Policy "default-src 'self' http: https: data: blob: 'unsafe-inline'" always;
}
```

---

## 🌐 **Web Portal Deployment**

### **Laravel Blade Portal Setup**
- [ ] Clone repository to server
- [ ] Install Composer dependencies
- [ ] Copy `.env.example` to `.env`
- [ ] Configure production environment variables
- [ ] Generate application key (`php artisan key:generate`)
- [ ] Run database migrations (`php artisan migrate`)
- [ ] Set proper file permissions
- [ ] Configure storage link (`php artisan storage:link`)
- [ ] Clear and cache configuration (`php artisan config:cache`)
- [ ] Clear and cache routes (`php artisan route:cache`)
- [ ] Clear and cache views (`php artisan view:cache`)

### **Environment Variables (Web Portal)**
```env
APP_NAME="StudentLink Portal"
APP_ENV=production
APP_KEY=base64:your-generated-key
APP_DEBUG=false
APP_URL=https://portal.your-domain.com

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=studentlink_production
DB_USERNAME=studentlink_user
DB_PASSWORD=secure-password

REDIS_HOST=127.0.0.1
REDIS_PASSWORD=null
REDIS_PORT=6379

# Same Firebase and Pusher config as backend
```

### **Nginx Configuration (Web Portal)**
```nginx
# /etc/nginx/sites-available/studentlink-portal
server {
    listen 80;
    server_name portal.your-domain.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name portal.your-domain.com;
    root /var/www/studentlink/web-portal/public;
    index index.php;

    ssl_certificate /etc/letsencrypt/live/portal.your-domain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/portal.your-domain.com/privkey.pem;

    location / {
        try_files $uri $uri/ /index.php?$query_string;
    }

    location ~ \.php$ {
        fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
        fastcgi_index index.php;
        fastcgi_param SCRIPT_FILENAME $realpath_root$fastcgi_script_name;
        include fastcgi_params;
    }

    location ~ /\.ht {
        deny all;
    }

    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-XSS-Protection "1; mode=block" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header Referrer-Policy "no-referrer-when-downgrade" always;
    add_header Content-Security-Policy "default-src 'self' http: https: data: blob: 'unsafe-inline'" always;
}
```

---

## 📱 **Mobile App Deployment**

### **Flutter App Build**
- [ ] Update API endpoints to production URLs
- [ ] Update Firebase configuration
- [ ] Update app version and build number
- [ ] Run `flutter clean`
- [ ] Run `flutter pub get`
- [ ] Run `flutter test` (all tests pass)
- [ ] Build release APK (`flutter build apk --release`)
- [ ] Build release AAB (`flutter build appbundle --release`)
- [ ] Test release build on physical devices
- [ ] Generate signed APK/AAB for Play Store

### **Production Configuration**
```dart
// lib/config/app_config.dart
class AppConfig {
  static const String apiBaseUrl = 'https://api.your-domain.com/api';
  static const String webPortalUrl = 'https://portal.your-domain.com';
  static const bool isProduction = true;
  static const bool enableLogging = false;
}
```

### **Firebase Configuration**
- [ ] Update `google-services.json` (Android)
- [ ] Update `GoogleService-Info.plist` (iOS)
- [ ] Configure Firebase project settings
- [ ] Set up push notifications
- [ ] Configure authentication providers
- [ ] Set up Firestore security rules (if used)

---

## 🗄️ **Database Setup**

### **MySQL Configuration**
```sql
-- Create database
CREATE DATABASE studentlink_production CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user
CREATE USER 'studentlink_user'@'localhost' IDENTIFIED BY 'secure-password';
GRANT ALL PRIVILEGES ON studentlink_production.* TO 'studentlink_user'@'localhost';
FLUSH PRIVILEGES;

-- Optimize MySQL for production
SET GLOBAL innodb_buffer_pool_size = 2G;
SET GLOBAL max_connections = 200;
SET GLOBAL query_cache_size = 64M;
```

### **Database Migration & Seeding**
```bash
# Run migrations
php artisan migrate --force

# Run seeders
php artisan db:seed --force

# Create admin user
php artisan tinker
>>> User::create([
    'firebase_uid' => 'admin-uid',
    'email' => 'admin@bestlink.edu.ph',
    'first_name' => 'Admin',
    'last_name' => 'User',
    'role' => 'admin',
    'is_active' => true
]);
```

---

## 🔒 **Security Configuration**

### **Server Security**
- [ ] Update system packages (`sudo apt update && sudo apt upgrade`)
- [ ] Configure UFW firewall
- [ ] Disable root SSH login
- [ ] Set up SSH key authentication
- [ ] Configure fail2ban
- [ ] Set up log monitoring
- [ ] Configure automatic security updates

### **UFW Firewall Rules**
```bash
# Enable UFW
sudo ufw enable

# Allow SSH
sudo ufw allow 22

# Allow HTTP/HTTPS
sudo ufw allow 80
sudo ufw allow 443

# Allow MySQL (if needed from external)
sudo ufw allow 3306

# Allow Redis (if needed from external)
sudo ufw allow 6379
```

### **SSL Certificate Setup**
```bash
# Install Certbot
sudo apt install certbot python3-certbot-nginx

# Get SSL certificate for API
sudo certbot --nginx -d api.your-domain.com

# Get SSL certificate for Portal
sudo certbot --nginx -d portal.your-domain.com

# Auto-renewal
sudo crontab -e
# Add: 0 12 * * * /usr/bin/certbot renew --quiet
```

---

## 📊 **Monitoring & Logging**

### **Application Monitoring**
- [ ] Set up log rotation
- [ ] Configure error logging
- [ ] Set up performance monitoring
- [ ] Configure uptime monitoring
- [ ] Set up database monitoring
- [ ] Configure disk space monitoring
- [ ] Set up memory usage monitoring

### **Log Configuration**
```bash
# Laravel log rotation
sudo nano /etc/logrotate.d/laravel

# Content:
/var/www/studentlink/*/storage/logs/*.log {
    daily
    missingok
    rotate 14
    compress
    notifempty
    create 644 www-data www-data
    postrotate
        /usr/bin/systemctl reload php8.1-fpm
    endscript
}
```

---

## 🚀 **Deployment Process**

### **Automated Deployment (GitHub Actions)**
- [ ] Push code to main branch
- [ ] GitHub Actions triggers deployment
- [ ] Code is pulled to server
- [ ] Dependencies are installed
- [ ] Database migrations run
- [ ] Application cache is cleared
- [ ] Services are restarted
- [ ] Health checks are performed

### **Manual Deployment Steps**
```bash
# 1. Pull latest code
cd /var/www/studentlink
git pull origin main

# 2. Install/update dependencies
cd backend && composer install --no-dev --optimize-autoloader
cd ../web-portal && composer install --no-dev --optimize-autoloader

# 3. Run migrations
cd ../backend && php artisan migrate --force
cd ../web-portal && php artisan migrate --force

# 4. Clear caches
cd ../backend && php artisan config:cache && php artisan route:cache && php artisan view:cache
cd ../web-portal && php artisan config:cache && php artisan route:cache && php artisan view:cache

# 5. Restart services
sudo systemctl restart php8.1-fpm
sudo systemctl restart nginx
sudo systemctl restart redis
```

---

## ✅ **Post-Deployment Verification**

### **Health Checks**
- [ ] API endpoints responding correctly
- [ ] Web portal loading properly
- [ ] Database connections working
- [ ] Redis cache working
- [ ] File uploads working
- [ ] Email sending working
- [ ] Push notifications working
- [ ] SSL certificates valid
- [ ] Performance metrics acceptable

### **Functional Testing**
- [ ] User registration/login
- [ ] Concern submission
- [ ] Department navigation
- [ ] Admin dashboard access
- [ ] Staff management
- [ ] File upload/download
- [ ] Search functionality
- [ ] Mobile app connectivity

### **Performance Testing**
- [ ] Page load times < 3 seconds
- [ ] API response times < 500ms
- [ ] Database query performance
- [ ] Memory usage within limits
- [ ] CPU usage within limits
- [ ] Disk space usage acceptable

---

## 🔄 **Rollback Plan**

### **Rollback Procedures**
- [ ] Database backup available
- [ ] Code rollback procedure documented
- [ ] Configuration rollback procedure
- [ ] Service restart procedures
- [ ] Emergency contact information
- [ ] Rollback testing completed

### **Emergency Rollback**
```bash
# 1. Stop services
sudo systemctl stop nginx
sudo systemctl stop php8.1-fpm

# 2. Restore previous code
cd /var/www/studentlink
git checkout previous-stable-tag

# 3. Restore database (if needed)
mysql -u studentlink_user -p studentlink_production < backup.sql

# 4. Restart services
sudo systemctl start php8.1-fpm
sudo systemctl start nginx
```

---

## 📋 **Maintenance Schedule**

### **Daily Tasks**
- [ ] Check server resources (CPU, RAM, disk)
- [ ] Monitor application logs
- [ ] Check database performance
- [ ] Verify backup completion

### **Weekly Tasks**
- [ ] Review security logs
- [ ] Update system packages
- [ ] Clean up old log files
- [ ] Check SSL certificate expiry

### **Monthly Tasks**
- [ ] Review performance metrics
- [ ] Update application dependencies
- [ ] Test backup restoration
- [ ] Security audit
- [ ] Capacity planning review

---

## 📞 **Support & Contacts**

### **Emergency Contacts**
- [ ] System Administrator
- [ ] Database Administrator
- [ ] Development Team Lead
- [ ] Hosting Provider Support
- [ ] Domain Registrar Support

### **Documentation**
- [ ] Deployment guide updated
- [ ] API documentation updated
- [ ] User manual updated
- [ ] Troubleshooting guide updated
- [ ] Contact information updated

---

**Deployment Date**: ___________  
**Deployed By**: ___________  
**Verified By**: ___________  
**Next Review Date**: ___________
