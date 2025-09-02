# StudentLink Testing Guide

## 🧪 **Testing Strategy Overview**

This guide covers comprehensive testing for the StudentLink ecosystem including mobile app, backend API, and web portal.

## 📱 **Mobile App Testing (Flutter)**

### **Unit Testing**

#### **Test Structure**
```
test/
├── unit/
│   ├── models/
│   │   ├── user_test.dart
│   │   ├── concern_test.dart
│   │   └── department_test.dart
│   ├── services/
│   │   ├── api_service_test.dart
│   │   ├── auth_service_test.dart
│   │   └── search_service_test.dart
│   └── utils/
│       ├── validators_test.dart
│       └── helpers_test.dart
├── widget/
│   ├── home_dashboard_test.dart
│   ├── concern_form_test.dart
│   └── department_card_test.dart
└── integration/
    ├── app_test.dart
    └── concern_flow_test.dart
```

#### **Running Tests**
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/unit/models/user_test.dart

# Run with coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

#### **Example Unit Test**
```dart
// test/unit/models/user_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:studentlink/models/user.dart';

void main() {
  group('User Model Tests', () {
    test('should create user from JSON', () {
      // Arrange
      final json = {
        'id': 1,
        'email': 'test@bestlink.edu.ph',
        'first_name': 'John',
        'last_name': 'Doe',
        'role': 'student',
        'student_id': '2024-00001',
        'department': 'Information Technology'
      };

      // Act
      final user = User.fromJson(json);

      // Assert
      expect(user.id, 1);
      expect(user.email, 'test@bestlink.edu.ph');
      expect(user.firstName, 'John');
      expect(user.lastName, 'Doe');
      expect(user.role, 'student');
      expect(user.studentId, '2024-00001');
      expect(user.department, 'Information Technology');
    });

    test('should convert user to JSON', () {
      // Arrange
      final user = User(
        id: 1,
        email: 'test@bestlink.edu.ph',
        firstName: 'John',
        lastName: 'Doe',
        role: 'student',
        studentId: '2024-00001',
        department: 'Information Technology',
      );

      // Act
      final json = user.toJson();

      // Assert
      expect(json['id'], 1);
      expect(json['email'], 'test@bestlink.edu.ph');
      expect(json['first_name'], 'John');
      expect(json['last_name'], 'Doe');
      expect(json['role'], 'student');
      expect(json['student_id'], '2024-00001');
      expect(json['department'], 'Information Technology');
    });
  });
}
```

### **Widget Testing**

#### **Example Widget Test**
```dart
// test/widget/department_card_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:studentlink/presentation/home_dashboard/widgets/department_card_widget.dart';

void main() {
  group('DepartmentCardWidget Tests', () {
    testWidgets('should display department information correctly', (WidgetTester tester) async {
      // Arrange
      final department = {
        'id': 1,
        'name': 'Information Technology',
        'description': 'IT Department Description',
        'icon': 'assets/icons/it_icon.png',
      };

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DepartmentCardWidget(
              department: department,
              onTap: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('Information Technology'), findsOneWidget);
      expect(find.text('IT Department Description'), findsOneWidget);
      expect(find.byType(InkWell), findsOneWidget);
    });

    testWidgets('should call onTap when tapped', (WidgetTester tester) async {
      // Arrange
      bool tapped = false;
      final department = {
        'id': 1,
        'name': 'Information Technology',
        'description': 'IT Department Description',
        'icon': 'assets/icons/it_icon.png',
      };

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DepartmentCardWidget(
              department: department,
              onTap: () => tapped = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(InkWell));
      await tester.pump();

      // Assert
      expect(tapped, true);
    });
  });
}
```

### **Integration Testing**

#### **Example Integration Test**
```dart
// test/integration/concern_flow_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:studentlink/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Concern Submission Flow', () {
    testWidgets('should complete concern submission flow', (WidgetTester tester) async {
      // Start the app
      app.main();
      await tester.pumpAndSettle();

      // Navigate to submit concern
      await tester.tap(find.text('Submit Concern'));
      await tester.pumpAndSettle();

      // Fill concern form
      await tester.enterText(find.byKey(Key('concern_title')), 'Test Concern');
      await tester.enterText(find.byKey(Key('concern_description')), 'Test Description');
      
      // Select department
      await tester.tap(find.byKey(Key('department_dropdown')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Information Technology'));
      await tester.pumpAndSettle();

      // Submit concern
      await tester.tap(find.text('Submit'));
      await tester.pumpAndSettle();

      // Verify success message
      expect(find.text('Concern submitted successfully'), findsOneWidget);
    });
  });
}
```

---

## 🔧 **Backend API Testing (Laravel)**

### **Unit Testing**

#### **Test Structure**
```
backend/tests/
├── Unit/
│   ├── Models/
│   │   ├── UserTest.php
│   │   ├── ConcernTest.php
│   │   └── DepartmentTest.php
│   ├── Services/
│   │   ├── FirebaseAuthServiceTest.php
│   │   └── NotificationServiceTest.php
│   └── Helpers/
│       └── ValidationHelperTest.php
├── Feature/
│   ├── AuthTest.php
│   ├── ConcernTest.php
│   ├── DepartmentTest.php
│   └── UserTest.php
└── TestCase.php
```

#### **Running Tests**
```bash
# Run all tests
php artisan test

# Run specific test
php artisan test --filter=UserTest

# Run with coverage
php artisan test --coverage
```

#### **Example Unit Test**
```php
// backend/tests/Unit/Models/UserTest.php
<?php

namespace Tests\Unit\Models;

use Tests\TestCase;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;

class UserTest extends TestCase
{
    use RefreshDatabase;

    public function test_user_can_be_created()
    {
        $user = User::create([
            'firebase_uid' => 'test-uid-123',
            'email' => 'test@bestlink.edu.ph',
            'first_name' => 'John',
            'last_name' => 'Doe',
            'phone_number' => '+639123456789',
            'role' => 'student',
            'student_id' => '2024-00001',
            'department' => 'Information Technology',
        ]);

        $this->assertDatabaseHas('users', [
            'email' => 'test@bestlink.edu.ph',
            'first_name' => 'John',
            'last_name' => 'Doe',
        ]);
    }

    public function test_user_has_concerns_relationship()
    {
        $user = User::factory()->create();
        $concern = $user->concerns()->create([
            'title' => 'Test Concern',
            'description' => 'Test Description',
            'category' => 'academic',
            'priority' => 'medium',
            'department_id' => 1,
        ]);

        $this->assertTrue($user->concerns->contains($concern));
    }
}
```

### **Feature Testing**

#### **Example Feature Test**
```php
// backend/tests/Feature/ConcernTest.php
<?php

namespace Tests\Feature;

use Tests\TestCase;
use App\Models\User;
use App\Models\Concern;
use App\Models\Department;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;

class ConcernTest extends TestCase
{
    use RefreshDatabase;

    public function test_user_can_create_concern()
    {
        $user = User::factory()->create();
        $department = Department::factory()->create();
        
        Sanctum::actingAs($user);

        $concernData = [
            'title' => 'Test Concern',
            'description' => 'Test Description',
            'category' => 'academic',
            'priority' => 'medium',
            'department_id' => $department->id,
        ];

        $response = $this->postJson('/api/concerns', $concernData);

        $response->assertStatus(201)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        'id',
                        'title',
                        'description',
                        'category',
                        'priority',
                        'status',
                        'department_id',
                        'student_id',
                        'created_at',
                    ],
                    'message'
                ]);

        $this->assertDatabaseHas('concerns', [
            'title' => 'Test Concern',
            'student_id' => $user->id,
        ]);
    }

    public function test_user_can_view_own_concerns()
    {
        $user = User::factory()->create();
        $concern = Concern::factory()->create(['student_id' => $user->id]);
        
        Sanctum::actingAs($user);

        $response = $this->getJson('/api/concerns');

        $response->assertStatus(200)
                ->assertJsonCount(1, 'data.data');
    }

    public function test_user_cannot_view_other_users_concerns()
    {
        $user1 = User::factory()->create();
        $user2 = User::factory()->create();
        $concern = Concern::factory()->create(['student_id' => $user2->id]);
        
        Sanctum::actingAs($user1);

        $response = $this->getJson('/api/concerns');

        $response->assertStatus(200)
                ->assertJsonCount(0, 'data.data');
    }
}
```

---

## 🌐 **Web Portal Testing (Laravel Blade)**

### **Browser Testing with Laravel Dusk**

#### **Installation**
```bash
composer require --dev laravel/dusk
php artisan dusk:install
```

#### **Test Structure**
```
backend/tests/Browser/
├── LoginTest.php
├── DashboardTest.php
├── ConcernManagementTest.php
└── UserManagementTest.php
```

#### **Example Browser Test**
```php
// backend/tests/Browser/LoginTest.php
<?php

namespace Tests\Browser;

use Tests\DuskTestCase;
use Laravel\Dusk\Browser;
use App\Models\User;

class LoginTest extends DuskTestCase
{
    public function test_admin_can_login()
    {
        $admin = User::factory()->create([
            'role' => 'admin',
            'email' => 'admin@bestlink.edu.ph',
        ]);

        $this->browse(function (Browser $browser) use ($admin) {
            $browser->visit('/login')
                    ->type('email', $admin->email)
                    ->type('password', 'password')
                    ->press('Login')
                    ->assertPathIs('/admin/dashboard')
                    ->assertSee('Welcome, ' . $admin->first_name);
        });
    }

    public function test_staff_can_manage_concerns()
    {
        $staff = User::factory()->create(['role' => 'staff']);
        $concern = Concern::factory()->create();

        $this->browse(function (Browser $browser) use ($staff, $concern) {
            $browser->loginAs($staff)
                    ->visit('/staff/concerns')
                    ->assertSee($concern->title)
                    ->click('@assign-concern-' . $concern->id)
                    ->select('staff_id', $staff->id)
                    ->press('Assign')
                    ->assertSee('Concern assigned successfully');
        });
    }
}
```

---

## 🔄 **API Integration Testing**

### **Postman Collection Testing**

#### **Collection Structure**
```json
{
  "info": {
    "name": "StudentLink API Tests",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "item": [
    {
      "name": "Authentication",
      "item": [
        {
          "name": "Login",
          "event": [
            {
              "listen": "test",
              "script": {
                "exec": [
                  "pm.test('Status code is 200', function () {",
                  "    pm.response.to.have.status(200);",
                  "});",
                  "",
                  "pm.test('Response has token', function () {",
                  "    var jsonData = pm.response.json();",
                  "    pm.expect(jsonData.data.token).to.exist;",
                  "    pm.environment.set('auth_token', jsonData.data.token);",
                  "});"
                ]
              }
            }
          ]
        }
      ]
    },
    {
      "name": "Concerns",
      "item": [
        {
          "name": "Create Concern",
          "event": [
            {
              "listen": "test",
              "script": {
                "exec": [
                  "pm.test('Status code is 201', function () {",
                  "    pm.response.to.have.status(201);",
                  "});",
                  "",
                  "pm.test('Concern created successfully', function () {",
                  "    var jsonData = pm.response.json();",
                  "    pm.expect(jsonData.success).to.be.true;",
                  "    pm.expect(jsonData.data.title).to.exist;",
                  "});"
                ]
              }
            }
          ]
        }
      ]
    }
  ]
}
```

### **Automated API Testing with Newman**
```bash
# Install Newman
npm install -g newman

# Run collection
newman run StudentLink-API-Tests.postman_collection.json \
  --environment StudentLink-Dev.postman_environment.json \
  --reporters cli,html \
  --reporter-html-export report.html
```

---

## 🐳 **Docker Testing**

### **Docker Compose Test Environment**
```yaml
# docker-compose.test.yml
version: '3.8'

services:
  mysql-test:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: root
      MYSQL_DATABASE: studentlink_test
    ports:
      - "3307:3306"

  redis-test:
    image: redis:alpine
    ports:
      - "6380:6379"

  backend-test:
    build:
      context: ./backend
      dockerfile: Dockerfile
    environment:
      - APP_ENV=testing
      - DB_CONNECTION=mysql
      - DB_HOST=mysql-test
      - DB_DATABASE=studentlink_test
      - REDIS_HOST=redis-test
    depends_on:
      - mysql-test
      - redis-test
    command: php artisan test
```

### **Running Docker Tests**
```bash
# Run backend tests in Docker
docker-compose -f docker-compose.test.yml up --build backend-test

# Run with coverage
docker-compose -f docker-compose.test.yml run backend-test php artisan test --coverage
```

---

## 📊 **Performance Testing**

### **Load Testing with Artillery**
```yaml
# artillery-config.yml
config:
  target: 'https://your-domain.com'
  phases:
    - duration: 60
      arrivalRate: 10
    - duration: 120
      arrivalRate: 20
    - duration: 60
      arrivalRate: 10

scenarios:
  - name: "API Load Test"
    weight: 100
    flow:
      - post:
          url: "/api/auth/login"
          json:
            firebase_token: "{{ $randomString() }}"
      - get:
          url: "/api/departments"
          headers:
            Authorization: "Bearer {{ token }}"
      - post:
          url: "/api/concerns"
          json:
            title: "Load Test Concern"
            description: "Testing under load"
            category: "technical"
            department_id: 1
```

### **Running Load Tests**
```bash
# Install Artillery
npm install -g artillery

# Run load test
artillery run artillery-config.yml
```

---

## 🔍 **Security Testing**

### **OWASP ZAP Security Testing**
```bash
# Install OWASP ZAP
docker run -t owasp/zap2docker-stable zap-baseline.py \
  -t https://your-domain.com \
  -J zap-report.json \
  -x zap-report.xml
```

### **Laravel Security Testing**
```bash
# Install security packages
composer require --dev roave/security-advisories:dev-master
composer require --dev enlightn/security-checker

# Run security checks
./vendor/bin/security-checker security:check
```

---

## 📈 **Test Coverage**

### **Coverage Goals**
- **Unit Tests**: 90%+ coverage
- **Feature Tests**: 80%+ coverage
- **Integration Tests**: 70%+ coverage
- **Browser Tests**: 60%+ coverage

### **Coverage Reports**
```bash
# Flutter coverage
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html

# Laravel coverage
php artisan test --coverage
```

---

## 🚀 **CI/CD Testing Pipeline**

### **GitHub Actions Test Workflow**
```yaml
# .github/workflows/test.yml
name: Test Suite

on: [push, pull_request]

jobs:
  flutter-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter test --coverage
      - uses: codecov/codecov-action@v3

  laravel-tests:
    runs-on: ubuntu-latest
    services:
      mysql:
        image: mysql:8.0
        env:
          MYSQL_ROOT_PASSWORD: root
          MYSQL_DATABASE: studentlink_test
        ports:
          - 3306:3306
    steps:
      - uses: actions/checkout@v3
      - uses: shivammathur/setup-php@v2
        with:
          php-version: '8.1'
      - run: composer install
      - run: php artisan test --coverage
```

---

## 📋 **Test Checklist**

### **Pre-Release Testing**
- [ ] All unit tests pass
- [ ] All feature tests pass
- [ ] All integration tests pass
- [ ] All browser tests pass
- [ ] API endpoints tested with Postman
- [ ] Performance tests completed
- [ ] Security tests completed
- [ ] Test coverage meets requirements
- [ ] Manual testing on different devices
- [ ] Cross-browser testing (web portal)
- [ ] Database migration tests
- [ ] Error handling tests
- [ ] Authentication/authorization tests

### **Mobile App Testing**
- [ ] Login/logout flow
- [ ] Concern submission flow
- [ ] Department navigation
- [ ] Search functionality
- [ ] Offline functionality
- [ ] Push notifications
- [ ] File upload/download
- [ ] UI responsiveness
- [ ] Performance on low-end devices

### **Backend API Testing**
- [ ] Authentication endpoints
- [ ] CRUD operations
- [ ] Data validation
- [ ] Error responses
- [ ] Rate limiting
- [ ] File upload handling
- [ ] Database relationships
- [ ] API documentation accuracy

### **Web Portal Testing**
- [ ] Admin dashboard
- [ ] Staff management
- [ ] Concern management
- [ ] User management
- [ ] Analytics dashboard
- [ ] Responsive design
- [ ] Form validations
- [ ] Data export functionality

---

**Last Updated**: January 2025  
**Testing Framework**: Flutter Test, PHPUnit, Laravel Dusk, Postman, Artillery
