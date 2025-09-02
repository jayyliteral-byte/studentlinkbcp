import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../core/app_export.dart';

class ApiService {
  static const String _baseUrl = 'https://api.your-domain.com/api';
  static const String _webPortalUrl = 'https://portal.your-domain.com';
  
  // Development URLs (uncomment for local testing)
  // static const String _baseUrl = 'http://localhost:8000/api';
  // static const String _webPortalUrl = 'http://localhost:8001';
  
  static String? _authToken;
  static String? _firebaseToken;

  // Headers
  static Map<String, String> get _headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    if (_authToken != null) 'Authorization': 'Bearer $_authToken',
  };

  // Initialize service
  static Future<void> initialize() async {
    await _loadStoredTokens();
  }

  // Load stored tokens
  static Future<void> _loadStoredTokens() async {
    final prefs = await SharedPreferences.getInstance();
    _authToken = prefs.getString('auth_token');
    _firebaseToken = prefs.getString('firebase_token');
  }

  // Store tokens
  static Future<void> _storeTokens(String authToken, String? firebaseToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', authToken);
    if (firebaseToken != null) {
      await prefs.setString('firebase_token', firebaseToken);
    }
    _authToken = authToken;
    _firebaseToken = firebaseToken;
  }

  // Clear tokens
  static Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('firebase_token');
    _authToken = null;
    _firebaseToken = null;
  }

  // Check if user is authenticated
  static bool get isAuthenticated => _authToken != null;

  // Get current auth token
  static String? get authToken => _authToken;

  // ==================== AUTHENTICATION ====================

  /// Login with Firebase token
  static Future<ApiResponse<LoginResponse>> login(String firebaseToken) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: _headers,
        body: json.encode({'firebase_token': firebaseToken}),
      );

      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(data['data']);
        await _storeTokens(loginResponse.token, firebaseToken);
        return ApiResponse.success(loginResponse, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Login failed');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Register new user
  static Future<ApiResponse<User>> register(RegisterRequest request) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/register'),
        headers: _headers,
        body: json.encode(request.toJson()),
      );

      final data = json.decode(response.body);
      
      if (response.statusCode == 201) {
        final user = User.fromJson(data['data']['user']);
        return ApiResponse.success(user, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Registration failed');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Logout user
  static Future<ApiResponse<void>> logout() async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/logout'),
        headers: _headers,
      );

      await clearTokens();
      
      if (response.statusCode == 200) {
        return ApiResponse.success(null, 'Logged out successfully');
      } else {
        return ApiResponse.success(null, 'Logged out locally');
      }
    } catch (e) {
      await clearTokens();
      return ApiResponse.success(null, 'Logged out locally');
    }
  }

  // ==================== DEPARTMENTS ====================

  /// Get all departments
  static Future<ApiResponse<List<Department>>> getDepartments({
    String? type,
    String? search,
  }) async {
    try {
      final queryParams = <String, String>{};
      if (type != null) queryParams['type'] = type;
      if (search != null) queryParams['search'] = search;

      final uri = Uri.parse('$_baseUrl/departments').replace(
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      final response = await http.get(uri, headers: _headers);
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final departments = (data['data'] as List)
            .map((json) => Department.fromJson(json))
            .toList();
        return ApiResponse.success(departments, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to load departments');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Get specific department
  static Future<ApiResponse<Department>> getDepartment(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/departments/$id'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final department = Department.fromJson(data['data']);
        return ApiResponse.success(department, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Department not found');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // ==================== CONCERNS ====================

  /// Get user's concerns
  static Future<ApiResponse<PaginatedResponse<Concern>>> getConcerns({
    String? status,
    String? priority,
    String? category,
    int? departmentId,
    String? search,
    int page = 1,
  }) async {
    try {
      final queryParams = <String, String>{
        'page': page.toString(),
      };
      if (status != null) queryParams['status'] = status;
      if (priority != null) queryParams['priority'] = priority;
      if (category != null) queryParams['category'] = category;
      if (departmentId != null) queryParams['department_id'] = departmentId.toString();
      if (search != null) queryParams['search'] = search;

      final uri = Uri.parse('$_baseUrl/concerns').replace(
        queryParameters: queryParams,
      );

      final response = await http.get(uri, headers: _headers);
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final paginatedData = data['data'];
        final concerns = (paginatedData['data'] as List)
            .map((json) => Concern.fromJson(json))
            .toList();
        
        final paginatedResponse = PaginatedResponse<Concern>(
          data: concerns,
          currentPage: paginatedData['current_page'],
          lastPage: paginatedData['last_page'],
          perPage: paginatedData['per_page'],
          total: paginatedData['total'],
        );
        
        return ApiResponse.success(paginatedResponse, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to load concerns');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Create new concern
  static Future<ApiResponse<Concern>> createConcern(CreateConcernRequest request) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/concerns'),
        headers: _headers,
        body: json.encode(request.toJson()),
      );

      final data = json.decode(response.body);
      
      if (response.statusCode == 201) {
        final concern = Concern.fromJson(data['data']);
        return ApiResponse.success(concern, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to create concern');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Get specific concern
  static Future<ApiResponse<Concern>> getConcern(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/concerns/$id'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final concern = Concern.fromJson(data['data']);
        return ApiResponse.success(concern, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Concern not found');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Update concern
  static Future<ApiResponse<Concern>> updateConcern(int id, UpdateConcernRequest request) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/concerns/$id'),
        headers: _headers,
        body: json.encode(request.toJson()),
      );

      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final concern = Concern.fromJson(data['data']);
        return ApiResponse.success(concern, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to update concern');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Add message to concern
  static Future<ApiResponse<ConcernMessage>> addConcernMessage(
    int concernId,
    AddMessageRequest request,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/concerns/$concernId/messages'),
        headers: _headers,
        body: json.encode(request.toJson()),
      );

      final data = json.decode(response.body);
      
      if (response.statusCode == 201) {
        final message = ConcernMessage.fromJson(data['data']);
        return ApiResponse.success(message, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to add message');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // ==================== ANNOUNCEMENTS ====================

  /// Get announcements
  static Future<ApiResponse<PaginatedResponse<Announcement>>> getAnnouncements({
    int? departmentId,
    String? priority,
    String? targetAudience,
    String? search,
    bool includeExpired = false,
    int page = 1,
  }) async {
    try {
      final queryParams = <String, String>{
        'page': page.toString(),
        'include_expired': includeExpired.toString(),
      };
      if (departmentId != null) queryParams['department_id'] = departmentId.toString();
      if (priority != null) queryParams['priority'] = priority;
      if (targetAudience != null) queryParams['target_audience'] = targetAudience;
      if (search != null) queryParams['search'] = search;

      final uri = Uri.parse('$_baseUrl/announcements').replace(
        queryParameters: queryParams,
      );

      final response = await http.get(uri, headers: _headers);
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final paginatedData = data['data'];
        final announcements = (paginatedData['data'] as List)
            .map((json) => Announcement.fromJson(json))
            .toList();
        
        final paginatedResponse = PaginatedResponse<Announcement>(
          data: announcements,
          currentPage: paginatedData['current_page'],
          lastPage: paginatedData['last_page'],
          perPage: paginatedData['per_page'],
          total: paginatedData['total'],
        );
        
        return ApiResponse.success(paginatedResponse, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to load announcements');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Get urgent announcements
  static Future<ApiResponse<List<Announcement>>> getUrgentAnnouncements() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/announcements/urgent'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final announcements = (data['data'] as List)
            .map((json) => Announcement.fromJson(json))
            .toList();
        return ApiResponse.success(announcements, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to load urgent announcements');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // ==================== USER PROFILE ====================

  /// Get current user profile
  static Future<ApiResponse<User>> getCurrentUser() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/user'),
        headers: _headers,
      );
      
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final user = User.fromJson(data['data']);
        return ApiResponse.success(user, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to load profile');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  /// Update user profile
  static Future<ApiResponse<User>> updateProfile(UpdateProfileRequest request) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/user'),
        headers: _headers,
        body: json.encode(request.toJson()),
      );

      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        final user = User.fromJson(data['data']);
        return ApiResponse.success(user, data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to update profile');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // ==================== FILE UPLOAD ====================

  /// Upload file
  static Future<ApiResponse<String>> uploadFile(File file) async {
    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$_baseUrl/upload'),
      );
      
      request.headers.addAll(_headers);
      request.files.add(await http.MultipartFile.fromPath('file', file.path));
      
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      final data = json.decode(response.body);
      
      if (response.statusCode == 200) {
        return ApiResponse.success(data['data']['url'], data['message']);
      } else {
        return ApiResponse.error(data['message'] ?? 'Failed to upload file');
      }
    } catch (e) {
      return ApiResponse.error('Network error: ${e.toString()}');
    }
  }

  // ==================== UTILITY METHODS ====================

  /// Check network connectivity
  static Future<bool> checkConnectivity() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/health'),
        headers: _headers,
      ).timeout(const Duration(seconds: 5));
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Get web portal URL for specific page
  static String getWebPortalUrl(String page) {
    return '$_webPortalUrl/$page';
  }
}

// ==================== RESPONSE CLASSES ====================

class ApiResponse<T> {
  final bool success;
  final T? data;
  final String message;
  final String? error;

  ApiResponse._({
    required this.success,
    this.data,
    required this.message,
    this.error,
  });

  factory ApiResponse.success(T data, String message) {
    return ApiResponse._(
      success: true,
      data: data,
      message: message,
    );
  }

  factory ApiResponse.error(String error) {
    return ApiResponse._(
      success: false,
      message: error,
      error: error,
    );
  }
}

class PaginatedResponse<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  PaginatedResponse({
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });
}

// ==================== REQUEST/RESPONSE MODELS ====================

class LoginResponse {
  final User user;
  final String token;
  final String tokenType;

  LoginResponse({
    required this.user,
    required this.token,
    required this.tokenType,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      user: User.fromJson(json['user']),
      token: json['token'],
      tokenType: json['token_type'],
    );
  }
}

class RegisterRequest {
  final String firebaseUid;
  final String email;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String studentId;
  final String department;

  RegisterRequest({
    required this.firebaseUid,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.studentId,
    required this.department,
  });

  Map<String, dynamic> toJson() {
    return {
      'firebase_uid': firebaseUid,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'phone_number': phoneNumber,
      'student_id': studentId,
      'department': department,
    };
  }
}

class CreateConcernRequest {
  final String title;
  final String description;
  final String category;
  final String priority;
  final int departmentId;
  final List<String> attachments;
  final bool isAnonymous;

  CreateConcernRequest({
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.departmentId,
    this.attachments = const [],
    this.isAnonymous = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'department_id': departmentId,
      'attachments': attachments,
      'is_anonymous': isAnonymous,
    };
  }
}

class UpdateConcernRequest {
  final String? title;
  final String? description;
  final String? category;
  final String? priority;

  UpdateConcernRequest({
    this.title,
    this.description,
    this.category,
    this.priority,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (title != null) json['title'] = title;
    if (description != null) json['description'] = description;
    if (category != null) json['category'] = category;
    if (priority != null) json['priority'] = priority;
    return json;
  }
}

class AddMessageRequest {
  final String message;
  final List<String> attachments;
  final bool isInternal;

  AddMessageRequest({
    required this.message,
    this.attachments = const [],
    this.isInternal = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'attachments': attachments,
      'is_internal': isInternal,
    };
  }
}

class UpdateProfileRequest {
  final String? firstName;
  final String? lastName;
  final String? phoneNumber;
  final String? studentId;
  final String? department;

  UpdateProfileRequest({
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.studentId,
    this.department,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{};
    if (firstName != null) json['first_name'] = firstName;
    if (lastName != null) json['last_name'] = lastName;
    if (phoneNumber != null) json['phone_number'] = phoneNumber;
    if (studentId != null) json['student_id'] = studentId;
    if (department != null) json['department'] = department;
    return json;
  }
}
