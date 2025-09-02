# StudentLink - Comprehensive Student Services Platform

**StudentLink** is a full-stack student services platform designed for Bestlink College of the Philippines. It consists of a Flutter mobile application, Laravel backend API, and Laravel Blade web portal for administrators and staff.

## 🏗️ Project Structure

```
studentlink-main/
├── mobile/                    # Flutter Mobile Application
│   ├── lib/                  # Dart source code
│   ├── android/              # Android configuration
│   ├── ios/                  # iOS configuration
│   ├── assets/               # Images and resources
│   └── pubspec.yaml          # Flutter dependencies
├── backend/                  # Laravel Backend API
│   ├── app/                  # Application logic
│   ├── database/             # Migrations and seeders
│   ├── routes/               # API routes
│   └── composer.json         # PHP dependencies
├── web-portal/               # Laravel Blade Admin Portal
│   ├── resources/views/      # Blade templates
│   ├── public/               # Static assets
│   └── composer.json         # PHP dependencies
├── shared/                   # Shared Types & Utilities
│   ├── types/                # TypeScript interfaces
│   ├── constants/            # Shared constants
│   └── utils/                # Utility functions
├── docs/                     # Documentation
├── .github/                  # GitHub workflows and templates
├── docker-compose.yml        # Local development setup
└── README.md                 # This file
```

## 🚀 Quick Start

### Prerequisites
- **Flutter SDK** (3.16.0 or higher)
- **PHP** (8.1 or higher)
- **Composer** (PHP dependency manager)
- **MySQL** (8.0 or higher)
- **Docker & Docker Compose** (for containerized development)

### Local Development Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd studentlink-main
   ```

2. **Start services with Docker**
   ```bash
   docker-compose up -d
   ```

3. **Mobile App Development**
   ```bash
   cd mobile
   flutter pub get
   flutter run
   ```

4. **Backend API Development**
   ```bash
   cd backend
   composer install
   cp env.example .env
   php artisan key:generate
   php artisan migrate
   php artisan serve
   ```

5. **Web Portal Development**
   ```bash
   cd web-portal
   composer install
   cp env.example .env
   php artisan key:generate
   php artisan migrate
   php artisan serve --port=8001
   ```

## 📱 Components

### Mobile Application (Flutter)
- **Status**: ✅ **COMPLETED** - Frontend Implementation
- **Features**: 
  - 12 Academic Departments with unique details
  - 12 Student Services with specific information
  - Real-time search functionality
  - Concern submission and tracking
  - Messages, Notifications, and Profile screens
  - Responsive design for all screen sizes

### Backend API (Laravel)
- **Status**: 🚧 **IN DEVELOPMENT**
- **Features**:
  - RESTful API endpoints
  - Firebase Authentication integration
  - MySQL database with proper schemas
  - JWT token management
  - Real-time notifications with Pusher
  - OpenAI GPT-3.5 integration for AI assistance

### Web Portal (Laravel Blade)
- **Status**: 🚧 **IN DEVELOPMENT**
- **Features**:
  - Admin dashboard with analytics
  - Staff management interface
  - Concern management system
  - Announcement creation and management
  - User role management
  - Bootstrap-based responsive design

## 🛠️ Technology Stack

| Component | Technology |
|-----------|------------|
| **Mobile App** | Flutter (Dart) |
| **Backend API** | Laravel (PHP 8.1) |
| **Web Portal** | Laravel Blade, Bootstrap |
| **Database** | MySQL 8.0 |
| **Authentication** | Firebase Auth |
| **Notifications** | Firebase Cloud Messaging |
| **AI Integration** | OpenAI GPT-3.5 API, Dialogflow |
| **Cache** | Redis |
| **Containerization** | Docker & Docker Compose |
| **Version Control** | GitHub |

## 📊 Academic Departments & Services

### Academic Departments (12)
1. Information Technology - BS Information Technology
2. Hospitality Management - BS Hospitality Management
3. Office Administration - BS Office Administration
4. Business Administration - BS Business Administration
5. Criminology - BS Criminology
6. Elementary Education - Bachelor of Elementary Education
7. Secondary Education - Bachelor of Secondary Education
8. Computer Engineering - BS Computer Engineering
9. Tourism Management - BS Tourism Management
10. Entrepreneurship - BS Entrepreneurship
11. Accounting Information System - BS Accounting Information System
12. Psychology - BS Psychology

### Student Services (12)
1. Guidance and Counseling
2. Health Services (Clinic)
3. Scholarship and Financial Assistance
4. Registrar
5. Library Services
6. IT Services
7. Student Affairs
8. Admissions Office
9. Career Services
10. Disability Services
11. International Student Services
12. Alumni Relations

## 🔧 Development Workflow

### Git Workflow
- **main**: Production-ready code
- **develop**: Integration branch for features
- **feature/**: Feature development branches
- **hotfix/**: Critical bug fixes

### CI/CD Pipeline
- Automated testing for all components
- Code quality checks
- Security vulnerability scanning
- Automated deployment to staging

### Code Standards
- **Flutter**: Follow Dart style guide
- **Laravel**: Follow PSR-12 coding standards
- **TypeScript**: Follow strict type checking
- **Documentation**: Comprehensive inline documentation

## 📚 Documentation

- [Frontend Implementation Guide](docs/frontend_apk_implementation.md)
- [API Documentation](docs/api_documentation.md) (Coming Soon)
- [Database Schema](docs/database_schema.md) (Coming Soon)
- [Deployment Guide](docs/deployment_guide.md) (Coming Soon)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Issue Templates
- [Bug Report](.github/ISSUE_TEMPLATE/bug_report.md)
- [Feature Request](.github/ISSUE_TEMPLATE/feature_request.md)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🏫 Institution

**Bestlink College of the Philippines**
- Comprehensive student services platform
- Modern technology integration
- Enhanced student experience

## 📞 Support

For support and questions:
- Create an issue in the GitHub repository
- Contact the development team
- Check the documentation in the `docs/` folder

---

**Project Status**: Frontend Complete ✅ | Backend In Development 🚧 | Web Portal In Development 🚧

**Last Updated**: January 2025
