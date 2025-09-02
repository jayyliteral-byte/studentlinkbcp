# StudentLink API Documentation

## 🚀 **Base URL**
```
Production: https://your-domain.com/api
Development: http://localhost:8000/api
```

## 🔐 **Authentication**

### **Firebase Token Authentication**
All protected endpoints require a Firebase token in the Authorization header:

```http
Authorization: Bearer <firebase_token>
```

### **Sanctum Token**
After Firebase authentication, use the returned Sanctum token:

```http
Authorization: Bearer <sanctum_token>
```

## 📚 **API Endpoints**

### **Authentication Endpoints**

#### **POST** `/auth/login`
Login with Firebase token

**Request Body:**
```json
{
  "firebase_token": "string"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "user": {
      "id": 1,
      "email": "student@bestlink.edu.ph",
      "first_name": "John",
      "last_name": "Doe",
      "role": "student",
      "student_id": "2024-00001",
      "department": "Information Technology"
    },
    "token": "sanctum_token_here",
    "token_type": "Bearer"
  },
  "message": "Login successful"
}
```

#### **POST** `/auth/register`
Register new user

**Request Body:**
```json
{
  "firebase_uid": "string",
  "email": "student@bestlink.edu.ph",
  "first_name": "John",
  "last_name": "Doe",
  "phone_number": "+639123456789",
  "student_id": "2024-00001",
  "department": "Information Technology"
}
```

#### **POST** `/auth/verify-firebase-token`
Verify Firebase token

**Request Body:**
```json
{
  "firebase_token": "string"
}
```

#### **POST** `/auth/logout`
Logout user (requires authentication)

---

### **Department Endpoints**

#### **GET** `/departments`
Get all departments

**Query Parameters:**
- `type` (optional): Filter by type (`academic`, `student_service`, `administrative`)
- `search` (optional): Search in name and description

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "name": "Information Technology",
      "description": "The Information Technology department...",
      "type": "academic",
      "location": "Building A, 2nd Floor",
      "phone": "+63 2 1234-5678",
      "email": "it@bestlink.edu.ph",
      "office_hours": "Monday - Friday: 8:00 AM - 5:00 PM",
      "services": ["BS Information Technology", "Computer Programming"],
      "procedures": ["Submit application form", "Provide academic transcripts"]
    }
  ],
  "message": "Departments retrieved successfully"
}
```

#### **GET** `/departments/{id}`
Get specific department

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "name": "Information Technology",
    "description": "The Information Technology department...",
    "type": "academic",
    "location": "Building A, 2nd Floor",
    "phone": "+63 2 1234-5678",
    "email": "it@bestlink.edu.ph",
    "office_hours": "Monday - Friday: 8:00 AM - 5:00 PM",
    "services": ["BS Information Technology", "Computer Programming"],
    "procedures": ["Submit application form", "Provide academic transcripts"],
    "announcements": [
      {
        "id": 1,
        "title": "New Course Offering",
        "content": "We are pleased to announce...",
        "priority": "high",
        "published_at": "2024-01-15T08:00:00Z"
      }
    ]
  },
  "message": "Department retrieved successfully"
}
```

---

### **Concern Endpoints**

#### **GET** `/concerns`
Get user's concerns (requires authentication)

**Query Parameters:**
- `status` (optional): Filter by status (`pending`, `in_progress`, `resolved`, `closed`)
- `priority` (optional): Filter by priority (`low`, `medium`, `high`, `urgent`)
- `category` (optional): Filter by category (`academic`, `financial`, `personal`, `technical`, `facility`, `other`)
- `department_id` (optional): Filter by department
- `search` (optional): Search in title and description

**Response:**
```json
{
  "success": true,
  "data": {
    "data": [
      {
        "id": 1,
        "title": "Need help with enrollment",
        "description": "I'm having trouble with my enrollment process...",
        "category": "academic",
        "priority": "medium",
        "status": "pending",
        "department_id": 1,
        "student_id": 1,
        "assigned_staff_id": null,
        "is_anonymous": false,
        "created_at": "2024-01-15T10:30:00Z",
        "updated_at": "2024-01-15T10:30:00Z",
        "department": {
          "id": 1,
          "name": "Information Technology"
        },
        "student": {
          "id": 1,
          "first_name": "John",
          "last_name": "Doe"
        }
      }
    ],
    "current_page": 1,
    "last_page": 1,
    "per_page": 15,
    "total": 1
  },
  "message": "Concerns retrieved successfully"
}
```

#### **POST** `/concerns`
Create new concern (requires authentication)

**Request Body:**
```json
{
  "title": "Need help with enrollment",
  "description": "I'm having trouble with my enrollment process...",
  "category": "academic",
  "priority": "medium",
  "department_id": 1,
  "attachments": ["file1.jpg", "file2.pdf"],
  "is_anonymous": false
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "title": "Need help with enrollment",
    "description": "I'm having trouble with my enrollment process...",
    "category": "academic",
    "priority": "medium",
    "status": "pending",
    "department_id": 1,
    "student_id": 1,
    "assigned_staff_id": null,
    "is_anonymous": false,
    "created_at": "2024-01-15T10:30:00Z",
    "updated_at": "2024-01-15T10:30:00Z",
    "department": {
      "id": 1,
      "name": "Information Technology"
    },
    "student": {
      "id": 1,
      "first_name": "John",
      "last_name": "Doe"
    }
  },
  "message": "Concern submitted successfully"
}
```

#### **GET** `/concerns/{id}`
Get specific concern (requires authentication)

#### **PUT** `/concerns/{id}`
Update concern (requires authentication)

#### **DELETE** `/concerns/{id}`
Delete concern (requires authentication)

#### **POST** `/concerns/{id}/messages`
Add message to concern (requires authentication)

**Request Body:**
```json
{
  "message": "Thank you for your response. I will follow up on this.",
  "attachments": ["file1.jpg"],
  "is_internal": false
}
```

#### **PUT** `/concerns/{id}/status`
Update concern status (requires authentication)

**Request Body:**
```json
{
  "status": "in_progress"
}
```

---

### **Announcement Endpoints**

#### **GET** `/announcements`
Get all announcements

**Query Parameters:**
- `department_id` (optional): Filter by department
- `priority` (optional): Filter by priority (`low`, `medium`, `high`, `urgent`)
- `target_audience` (optional): Filter by target audience
- `search` (optional): Search in title and content
- `include_expired` (optional): Include expired announcements (default: false)

**Response:**
```json
{
  "success": true,
  "data": {
    "data": [
      {
        "id": 1,
        "title": "New Course Offering",
        "content": "We are pleased to announce a new course...",
        "department_id": 1,
        "priority": "high",
        "target_audience": ["students", "faculty"],
        "is_active": true,
        "published_at": "2024-01-15T08:00:00Z",
        "expires_at": "2024-02-15T23:59:59Z",
        "created_at": "2024-01-15T08:00:00Z",
        "department": {
          "id": 1,
          "name": "Information Technology"
        }
      }
    ],
    "current_page": 1,
    "last_page": 1,
    "per_page": 15,
    "total": 1
  },
  "message": "Announcements retrieved successfully"
}
```

#### **GET** `/announcements/urgent`
Get urgent announcements

#### **GET** `/announcements/recent`
Get recent announcements

**Query Parameters:**
- `limit` (optional): Number of announcements (default: 10)

---

### **User Endpoints**

#### **GET** `/user`
Get current user profile (requires authentication)

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "email": "student@bestlink.edu.ph",
    "first_name": "John",
    "last_name": "Doe",
    "phone_number": "+639123456789",
    "profile_image": "profile-images/user1.jpg",
    "role": "student",
    "student_id": "2024-00001",
    "department": "Information Technology",
    "is_active": true,
    "created_at": "2024-01-01T00:00:00Z",
    "updated_at": "2024-01-15T10:30:00Z",
    "concerns": [
      {
        "id": 1,
        "title": "Need help with enrollment",
        "status": "pending"
      }
    ]
  },
  "message": "Profile retrieved successfully"
}
```

#### **PUT** `/user`
Update current user profile (requires authentication)

**Request Body:**
```json
{
  "first_name": "John",
  "last_name": "Doe",
  "phone_number": "+639123456789",
  "student_id": "2024-00001",
  "department": "Information Technology"
}
```

---

### **Admin Endpoints** (Admin only)

#### **GET** `/admin/departments`
Get all departments (Admin only)

#### **POST** `/admin/departments`
Create department (Admin only)

#### **PUT** `/admin/departments/{id}`
Update department (Admin only)

#### **DELETE** `/admin/departments/{id}`
Delete department (Admin only)

#### **GET** `/admin/users`
Get all users (Admin only)

#### **PUT** `/admin/users/{id}`
Update user (Admin only)

#### **DELETE** `/admin/users/{id}`
Delete user (Admin only)

#### **GET** `/admin/analytics`
Get analytics data (Admin only)

**Response:**
```json
{
  "success": true,
  "data": {
    "total_users": 150,
    "total_concerns": 45,
    "resolved_concerns": 30,
    "pending_concerns": 15,
    "departments": [
      {
        "id": 1,
        "name": "Information Technology",
        "concern_count": 20
      }
    ],
    "concerns_by_status": {
      "pending": 15,
      "in_progress": 10,
      "resolved": 30,
      "closed": 5
    },
    "concerns_by_priority": {
      "low": 10,
      "medium": 20,
      "high": 10,
      "urgent": 5
    }
  },
  "message": "Analytics retrieved successfully"
}
```

---

### **Staff Endpoints** (Staff/Admin only)

#### **GET** `/staff/concerns`
Get staff concerns (Staff/Admin only)

#### **PUT** `/staff/concerns/{id}/assign`
Assign concern to staff (Staff/Admin only)

#### **POST** `/staff/concerns/{id}/response`
Add staff response (Staff/Admin only)

---

## 📝 **Error Responses**

### **Validation Error (422)**
```json
{
  "success": false,
  "message": "Validation failed",
  "errors": {
    "email": ["The email field is required."],
    "password": ["The password must be at least 8 characters."]
  }
}
```

### **Authentication Error (401)**
```json
{
  "success": false,
  "message": "Unauthenticated"
}
```

### **Authorization Error (403)**
```json
{
  "success": false,
  "message": "Unauthorized to view this concern"
}
```

### **Not Found Error (404)**
```json
{
  "success": false,
  "message": "Concern not found"
}
```

### **Server Error (500)**
```json
{
  "success": false,
  "message": "Internal server error"
}
```

---

## 🔧 **Rate Limiting**

- **Public endpoints**: 100 requests per minute
- **Authenticated endpoints**: 1000 requests per minute
- **Admin endpoints**: 2000 requests per minute

---

## 📱 **Mobile App Integration**

### **Flutter HTTP Client Example**
```dart
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'https://your-domain.com/api';
  static String? _token;

  static Future<Map<String, dynamic>> login(String firebaseToken) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'firebase_token': firebaseToken}),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      _token = data['data']['token'];
      return data;
    } else {
      throw Exception('Login failed');
    }
  }

  static Future<Map<String, dynamic>> getDepartments() async {
    final response = await http.get(
      Uri.parse('$baseUrl/departments'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $_token',
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load departments');
    }
  }
}
```

---

## 🧪 **Testing**

### **Postman Collection**
Import the Postman collection for testing all endpoints:

```json
{
  "info": {
    "name": "StudentLink API",
    "schema": "https://schema.getpostman.com/json/collection/v2.1.0/collection.json"
  },
  "variable": [
    {
      "key": "baseUrl",
      "value": "https://your-domain.com/api"
    },
    {
      "key": "token",
      "value": ""
    }
  ]
}
```

### **cURL Examples**

#### **Login**
```bash
curl -X POST https://your-domain.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"firebase_token": "your_firebase_token"}'
```

#### **Get Departments**
```bash
curl -X GET https://your-domain.com/api/departments \
  -H "Authorization: Bearer your_sanctum_token"
```

#### **Create Concern**
```bash
curl -X POST https://your-domain.com/api/concerns \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer your_sanctum_token" \
  -d '{
    "title": "Need help with enrollment",
    "description": "I am having trouble...",
    "category": "academic",
    "department_id": 1
  }'
```

---

## 📊 **API Status Codes**

| Code | Description |
|------|-------------|
| 200 | Success |
| 201 | Created |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 422 | Validation Error |
| 500 | Internal Server Error |

---

**Last Updated**: January 2025  
**API Version**: 1.0.0
