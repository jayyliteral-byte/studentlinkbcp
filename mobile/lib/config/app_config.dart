class AppConfig {
  // Environment configuration
  static const bool isProduction = false; // Set to true for production builds
  
  // API Configuration
  static const String _devApiUrl = 'http://localhost:8000/api';
  static const String _prodApiUrl = 'https://api.bcpstudentlink.online/api';
  
  static const String _devWebPortalUrl = 'http://localhost:8001';
  static const String _prodWebPortalUrl = 'https://portal.bcpstudentlink.online';
  
  // Get current API URL based on environment
  static String get apiBaseUrl => isProduction ? _prodApiUrl : _devApiUrl;
  static String get webPortalUrl => isProduction ? _prodWebPortalUrl : _devWebPortalUrl;
  
  // App Configuration
  static const String appName = 'StudentLink';
  static const String appVersion = '1.0.0';
  static const String collegeName = 'Bestlink College of the Philippines';
  
  // Feature Flags
  static const bool enableLogging = !isProduction;
  static const bool enableDebugMode = !isProduction;
  static const bool enableMockData = false; // Set to true to use mock data instead of API
  
  // API Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);
  
  // Pagination
  static const int defaultPageSize = 15;
  static const int maxPageSize = 100;
  
  // File Upload
  static const int maxFileSize = 10 * 1024 * 1024; // 10MB
  static const List<String> allowedImageTypes = ['jpg', 'jpeg', 'png', 'gif'];
  static const List<String> allowedDocumentTypes = ['pdf', 'doc', 'docx', 'txt'];
  
  // Cache Configuration
  static const Duration cacheExpiration = Duration(hours: 1);
  static const int maxCacheSize = 100; // Number of items
  
  // UI Configuration
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 8.0;
  static const double defaultBorderRadius = 8.0;
  static const double defaultElevation = 2.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Search Configuration
  static const int searchDebounceMs = 300;
  static const int minSearchLength = 2;
  static const int maxSearchResults = 50;
  
  // Notification Configuration
  static const Duration notificationTimeout = Duration(seconds: 3);
  static const int maxNotificationHistory = 100;
  
  // Error Messages
  static const String networkErrorMessage = 'Network connection error. Please check your internet connection.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String unknownErrorMessage = 'An unexpected error occurred. Please try again.';
  static const String authenticationErrorMessage = 'Authentication failed. Please login again.';
  static const String authorizationErrorMessage = 'You do not have permission to perform this action.';
  
  // Success Messages
  static const String concernSubmittedMessage = 'Concern submitted successfully!';
  static const String profileUpdatedMessage = 'Profile updated successfully!';
  static const String messageSentMessage = 'Message sent successfully!';
  
  // Validation Messages
  static const String requiredFieldMessage = 'This field is required';
  static const String invalidEmailMessage = 'Please enter a valid email address';
  static const String invalidPhoneMessage = 'Please enter a valid phone number';
  static const String passwordTooShortMessage = 'Password must be at least 8 characters';
  static const String fileTooLargeMessage = 'File size must be less than 10MB';
  static const String invalidFileTypeMessage = 'Invalid file type';
  
  // Department Types
  static const String academicDepartmentType = 'academic';
  static const String studentServiceType = 'student_service';
  static const String administrativeType = 'administrative';
  
  // Concern Categories
  static const List<String> concernCategories = [
    'academic',
    'financial',
    'personal',
    'technical',
    'facility',
    'other',
  ];
  
  // Concern Priorities
  static const List<String> concernPriorities = [
    'low',
    'medium',
    'high',
    'urgent',
  ];
  
  // Concern Statuses
  static const List<String> concernStatuses = [
    'pending',
    'in_progress',
    'resolved',
    'closed',
  ];
  
  // User Roles
  static const List<String> userRoles = [
    'student',
    'staff',
    'admin',
  ];
  
  // Announcement Priorities
  static const List<String> announcementPriorities = [
    'low',
    'medium',
    'high',
    'urgent',
  ];
  
  // Target Audiences
  static const List<String> targetAudiences = [
    'students',
    'faculty',
    'staff',
    'all',
  ];
  
  // Development Configuration
  static const Map<String, dynamic> devConfig = {
    'enableLogging': true,
    'enableDebugMode': true,
    'enableMockData': false,
    'apiUrl': _devApiUrl,
    'webPortalUrl': _devWebPortalUrl,
  };
  
  // Production Configuration
  static const Map<String, dynamic> prodConfig = {
    'enableLogging': false,
    'enableDebugMode': false,
    'enableMockData': false,
    'apiUrl': _prodApiUrl,
    'webPortalUrl': _prodWebPortalUrl,
  };
  
  // Get current configuration
  static Map<String, dynamic> get currentConfig => isProduction ? prodConfig : devConfig;
  
  // Helper methods
  static bool get isDevelopment => !isProduction;
  static bool get isDebugMode => enableDebugMode;
  static bool get shouldUseMockData => enableMockData;
  
  // Logging helper
  static void log(String message) {
    if (enableLogging) {
      print('[StudentLink] $message');
    }
  }
  
  // Debug helper
  static void debug(String message) {
    if (enableDebugMode) {
      print('[StudentLink Debug] $message');
    }
  }
  
  // Error logging
  static void logError(String message, [dynamic error, StackTrace? stackTrace]) {
    if (enableLogging) {
      print('[StudentLink Error] $message');
      if (error != null) {
        print('[StudentLink Error] Error: $error');
      }
      if (stackTrace != null) {
        print('[StudentLink Error] StackTrace: $stackTrace');
      }
    }
  }
}
