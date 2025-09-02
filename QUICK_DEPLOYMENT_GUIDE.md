# 🚀 Quick Deployment Guide for bcpstudentlink.online

## ✅ **What You Have**
- **Domain**: `bcpstudentlink.online` (configured in Hostinger DNS Manager)
- **VPS**: Hostinger KVM1 (1 vCPU, 4GB RAM, 50GB NVMe, 4TB bandwidth)
- **Project**: StudentLink (mobile app + backend + web portal)

## 🎯 **Quick Start (3 Steps)**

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

### **Step 2: Deploy to VPS**
Connect to your VPS via SSH and run:

```bash
# Download and run the deployment script
wget https://raw.githubusercontent.com/yourusername/studentlink-main/main/deploy.sh
chmod +x deploy.sh
sudo ./deploy.sh
```

### **Step 3: Update Mobile App**
In your mobile app, change the production URL:

```dart
// In mobile/lib/config/app_config.dart
static const bool isProduction = true; // Change this to true
```

## 🔧 **Manual Configuration (If Needed)**

### **Environment Variables**
Update these files with your actual values:

**Backend** (`/var/www/studentlink/backend/.env`):
```env
APP_URL=https://api.bcpstudentlink.online
DB_PASSWORD=your_secure_password
FIREBASE_PROJECT_ID=your_firebase_project_id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYOUR_PRIVATE_KEY\n-----END PRIVATE KEY-----\n"
FIREBASE_CLIENT_EMAIL=your_firebase_client_email
```

**Web Portal** (`/var/www/studentlink/web-portal/.env`):
```env
APP_URL=https://portal.bcpstudentlink.online
DB_PASSWORD=your_secure_password
API_BASE_URL=https://api.bcpstudentlink.online
```

## 🧪 **Testing Your Deployment**

### **Test API Endpoints**
```bash
curl https://api.bcpstudentlink.online/api/departments
curl https://api.bcpstudentlink.online/api/concerns
```

### **Test Web Portal**
Visit: `https://portal.bcpstudentlink.online`

### **Test Mobile App**
1. Update your mobile app's `AppConfig` to use production URLs
2. Build and install the app
3. Test all features

## 🚨 **Troubleshooting**

### **Common Issues:**

1. **502 Bad Gateway**
   ```bash
   systemctl status php8.2-fpm
   systemctl restart php8.2-fpm
   ```

2. **SSL Certificate Issues**
   ```bash
   certbot --nginx -d api.bcpstudentlink.online
   certbot --nginx -d portal.bcpstudentlink.online
   ```

3. **Database Connection Issues**
   ```bash
   mysql -u studentlink_user -p studentlink_db
   ```

4. **Permission Issues**
   ```bash
   chown -R www-data:www-data /var/www/studentlink
   chmod -R 755 /var/www/studentlink
   ```

### **Check Logs**
```bash
# Application logs
tail -f /var/www/studentlink/backend/storage/logs/laravel.log
tail -f /var/www/studentlink/web-portal/storage/logs/laravel.log

# Nginx logs
tail -f /var/log/nginx/access.log
tail -f /var/log/nginx/error.log
```

## 📱 **Mobile App Configuration**

### **Update API URL**
In your mobile app's `AppConfig`:

```dart
class AppConfig {
  static const bool isProduction = true; // Set to true for production
  
  // These will automatically use your domain
  static const String _prodApiUrl = 'https://api.bcpstudentlink.online/api';
  static const String _prodWebPortalUrl = 'https://portal.bcpstudentlink.online';
}
```

### **Firebase Configuration**
1. Update your Firebase project settings
2. Add your domain to authorized domains
3. Update the mobile app's Firebase configuration

## 🔒 **Security Checklist**

- [ ] SSL certificates installed and working
- [ ] Firewall configured (ports 22, 80, 443 only)
- [ ] Database secured with strong passwords
- [ ] File permissions set correctly
- [ ] Regular backups scheduled
- [ ] System updates automated

## 📊 **Monitoring**

### **Check System Status**
```bash
# Check services
systemctl status nginx php8.2-fpm mysql redis-server

# Check resource usage
htop
df -h

# Check MySQL status
mysqladmin -u root -p status
```

### **Performance Monitoring**
```bash
# Monitor logs in real-time
tail -f /var/log/nginx/access.log
tail -f /var/www/studentlink/backend/storage/logs/laravel.log
```

## 🎯 **Final URLs**

After deployment, your system will be accessible at:
- **API**: https://api.bcpstudentlink.online
- **Web Portal**: https://portal.bcpstudentlink.online
- **Mobile App**: Configured to use the API

## 🆘 **Need Help?**

If you encounter any issues:

1. **Check the logs** first
2. **Verify all services** are running
3. **Test individual components**
4. **Review the troubleshooting section**

## 🎉 **Success!**

Once everything is working:
1. ✅ Test all endpoints
2. ✅ Update your mobile app
3. ✅ Set up monitoring
4. ✅ Schedule regular backups
5. ✅ Monitor performance

Your StudentLink system is now live and ready to use! 🚀
