import '../config/app_config.dart';
import '../models/user.dart';
import 'api_service.dart';

class DataService {
  // Cache for departments
  static List<Department>? _departmentsCache;
  static DateTime? _departmentsCacheTime;
  
  // Cache for announcements
  static List<Announcement>? _announcementsCache;
  static DateTime? _announcementsCacheTime;
  
  // Cache for user concerns
  static List<Concern>? _concernsCache;
  static DateTime? _concernsCacheTime;

  // ==================== DEPARTMENTS ====================

  /// Get all departments with caching
  static Future<List<Department>> getDepartments({
    String? type,
    String? search,
    bool forceRefresh = false,
  }) async {
    try {
      // Check cache first
      if (!forceRefresh && 
          _departmentsCache != null && 
          _departmentsCacheTime != null &&
          DateTime.now().difference(_departmentsCacheTime!).compareTo(AppConfig.cacheExpiration) < 0) {
        AppConfig.debug('Returning cached departments');
        return _filterDepartments(_departmentsCache!, type: type, search: search);
      }

      AppConfig.log('Fetching departments from API');
      
      final response = await ApiService.getDepartments(
        type: type,
        search: search,
      );

      if (response.success && response.data != null) {
        _departmentsCache = response.data!;
        _departmentsCacheTime = DateTime.now();
        AppConfig.log('Departments cached successfully');
        return response.data!;
      } else {
        AppConfig.logError('Failed to fetch departments: ${response.error}');
        return _getMockDepartments();
      }
    } catch (e) {
      AppConfig.logError('Error fetching departments', e);
      return _getMockDepartments();
    }
  }

  /// Get specific department
  static Future<Department?> getDepartment(int id) async {
    try {
      AppConfig.log('Fetching department with ID: $id');
      
      final response = await ApiService.getDepartment(id);

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        AppConfig.logError('Failed to fetch department: ${response.error}');
        return _getMockDepartmentById(id);
      }
    } catch (e) {
      AppConfig.logError('Error fetching department', e);
      return _getMockDepartmentById(id);
    }
  }

  /// Get departments by type
  static Future<List<Department>> getDepartmentsByType(String type) async {
    final departments = await getDepartments(type: type);
    return departments.where((d) => d.type == type).toList();
  }

  /// Search departments
  static Future<List<Department>> searchDepartments(String query) async {
    if (query.length < AppConfig.minSearchLength) {
      return [];
    }
    
    final departments = await getDepartments(search: query);
    return departments.take(AppConfig.maxSearchResults).toList();
  }

  // ==================== ANNOUNCEMENTS ====================

  /// Get announcements with caching
  static Future<List<Announcement>> getAnnouncements({
    int? departmentId,
    String? priority,
    String? targetAudience,
    String? search,
    bool includeExpired = false,
    bool forceRefresh = false,
  }) async {
    try {
      // Check cache first
      if (!forceRefresh && 
          _announcementsCache != null && 
          _announcementsCacheTime != null &&
          DateTime.now().difference(_announcementsCacheTime!).compareTo(AppConfig.cacheExpiration) < 0) {
        AppConfig.debug('Returning cached announcements');
        return _filterAnnouncements(_announcementsCache!, 
          departmentId: departmentId,
          priority: priority,
          targetAudience: targetAudience,
          search: search,
          includeExpired: includeExpired,
        );
      }

      AppConfig.log('Fetching announcements from API');
      
      final response = await ApiService.getAnnouncements(
        departmentId: departmentId,
        priority: priority,
        targetAudience: targetAudience,
        search: search,
        includeExpired: includeExpired,
      );

      if (response.success && response.data != null) {
        _announcementsCache = response.data!.data;
        _announcementsCacheTime = DateTime.now();
        AppConfig.log('Announcements cached successfully');
        return response.data!.data;
      } else {
        AppConfig.logError('Failed to fetch announcements: ${response.error}');
        return _getMockAnnouncements();
      }
    } catch (e) {
      AppConfig.logError('Error fetching announcements', e);
      return _getMockAnnouncements();
    }
  }

  /// Get urgent announcements
  static Future<List<Announcement>> getUrgentAnnouncements() async {
    try {
      AppConfig.log('Fetching urgent announcements');
      
      final response = await ApiService.getUrgentAnnouncements();

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        AppConfig.logError('Failed to fetch urgent announcements: ${response.error}');
        return _getMockUrgentAnnouncements();
      }
    } catch (e) {
      AppConfig.logError('Error fetching urgent announcements', e);
      return _getMockUrgentAnnouncements();
    }
  }

  /// Get recent announcements
  static Future<List<Announcement>> getRecentAnnouncements({int limit = 10}) async {
    final announcements = await getAnnouncements();
    return announcements
        .where((a) => a.isPublished && !a.isExpired)
        .take(limit)
        .toList();
  }

  // ==================== CONCERNS ====================

  /// Get user concerns with caching
  static Future<List<Concern>> getUserConcerns({
    String? status,
    String? priority,
    String? category,
    int? departmentId,
    String? search,
    bool forceRefresh = false,
  }) async {
    try {
      // Check cache first
      if (!forceRefresh && 
          _concernsCache != null && 
          _concernsCacheTime != null &&
          DateTime.now().difference(_concernsCacheTime!).compareTo(AppConfig.cacheExpiration) < 0) {
        AppConfig.debug('Returning cached concerns');
        return _filterConcerns(_concernsCache!, 
          status: status,
          priority: priority,
          category: category,
          departmentId: departmentId,
          search: search,
        );
      }

      AppConfig.log('Fetching user concerns from API');
      
      final response = await ApiService.getConcerns(
        status: status,
        priority: priority,
        category: category,
        departmentId: departmentId,
        search: search,
      );

      if (response.success && response.data != null) {
        _concernsCache = response.data!.data;
        _concernsCacheTime = DateTime.now();
        AppConfig.log('Concerns cached successfully');
        return response.data!.data;
      } else {
        AppConfig.logError('Failed to fetch concerns: ${response.error}');
        return _getMockConcerns();
      }
    } catch (e) {
      AppConfig.logError('Error fetching concerns', e);
      return _getMockConcerns();
    }
  }

  /// Get specific concern
  static Future<Concern?> getConcern(int id) async {
    try {
      AppConfig.log('Fetching concern with ID: $id');
      
      final response = await ApiService.getConcern(id);

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        AppConfig.logError('Failed to fetch concern: ${response.error}');
        return _getMockConcernById(id);
      }
    } catch (e) {
      AppConfig.logError('Error fetching concern', e);
      return _getMockConcernById(id);
    }
  }

  /// Create new concern
  static Future<Concern?> createConcern({
    required String title,
    required String description,
    required String category,
    required String priority,
    required int departmentId,
    List<String> attachments = const [],
    bool isAnonymous = false,
  }) async {
    try {
      AppConfig.log('Creating new concern: $title');
      
      final request = CreateConcernRequest(
        title: title,
        description: description,
        category: category,
        priority: priority,
        departmentId: departmentId,
        attachments: attachments,
        isAnonymous: isAnonymous,
      );
      
      final response = await ApiService.createConcern(request);

      if (response.success && response.data != null) {
        // Clear concerns cache to force refresh
        _concernsCache = null;
        _concernsCacheTime = null;
        
        AppConfig.log('Concern created successfully');
        return response.data!;
      } else {
        AppConfig.logError('Failed to create concern: ${response.error}');
        return null;
      }
    } catch (e) {
      AppConfig.logError('Error creating concern', e);
      return null;
    }
  }

  /// Update concern
  static Future<Concern?> updateConcern({
    required int id,
    String? title,
    String? description,
    String? category,
    String? priority,
  }) async {
    try {
      AppConfig.log('Updating concern with ID: $id');
      
      final request = UpdateConcernRequest(
        title: title,
        description: description,
        category: category,
        priority: priority,
      );
      
      final response = await ApiService.updateConcern(id, request);

      if (response.success && response.data != null) {
        // Clear concerns cache to force refresh
        _concernsCache = null;
        _concernsCacheTime = null;
        
        AppConfig.log('Concern updated successfully');
        return response.data!;
      } else {
        AppConfig.logError('Failed to update concern: ${response.error}');
        return null;
      }
    } catch (e) {
      AppConfig.logError('Error updating concern', e);
      return null;
    }
  }

  /// Add message to concern
  static Future<ConcernMessage?> addConcernMessage({
    required int concernId,
    required String message,
    List<String> attachments = const [],
    bool isInternal = false,
  }) async {
    try {
      AppConfig.log('Adding message to concern with ID: $concernId');
      
      final request = AddMessageRequest(
        message: message,
        attachments: attachments,
        isInternal: isInternal,
      );
      
      final response = await ApiService.addConcernMessage(concernId, request);

      if (response.success && response.data != null) {
        // Clear concerns cache to force refresh
        _concernsCache = null;
        _concernsCacheTime = null;
        
        AppConfig.log('Message added successfully');
        return response.data!;
      } else {
        AppConfig.logError('Failed to add message: ${response.error}');
        return null;
      }
    } catch (e) {
      AppConfig.logError('Error adding message', e);
      return null;
    }
  }

  // ==================== USER PROFILE ====================

  /// Get current user profile
  static Future<User?> getCurrentUser() async {
    try {
      AppConfig.log('Fetching current user profile');
      
      final response = await ApiService.getCurrentUser();

      if (response.success && response.data != null) {
        return response.data!;
      } else {
        AppConfig.logError('Failed to fetch user profile: ${response.error}');
        return null;
      }
    } catch (e) {
      AppConfig.logError('Error fetching user profile', e);
      return null;
    }
  }

  /// Update user profile
  static Future<User?> updateUserProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? studentId,
    String? department,
  }) async {
    try {
      AppConfig.log('Updating user profile');
      
      final request = UpdateProfileRequest(
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
        studentId: studentId,
        department: department,
      );
      
      final response = await ApiService.updateProfile(request);

      if (response.success && response.data != null) {
        AppConfig.log('Profile updated successfully');
        return response.data!;
      } else {
        AppConfig.logError('Failed to update profile: ${response.error}');
        return null;
      }
    } catch (e) {
      AppConfig.logError('Error updating profile', e);
      return null;
    }
  }

  // ==================== CACHE MANAGEMENT ====================

  /// Clear all caches
  static void clearAllCaches() {
    _departmentsCache = null;
    _departmentsCacheTime = null;
    _announcementsCache = null;
    _announcementsCacheTime = null;
    _concernsCache = null;
    _concernsCacheTime = null;
    AppConfig.log('All caches cleared');
  }

  /// Clear specific cache
  static void clearCache(String type) {
    switch (type) {
      case 'departments':
        _departmentsCache = null;
        _departmentsCacheTime = null;
        break;
      case 'announcements':
        _announcementsCache = null;
        _announcementsCacheTime = null;
        break;
      case 'concerns':
        _concernsCache = null;
        _concernsCacheTime = null;
        break;
    }
    AppConfig.log('Cache cleared for type: $type');
  }

  // ==================== FILTERING METHODS ====================

  static List<Department> _filterDepartments(
    List<Department> departments, {
    String? type,
    String? search,
  }) {
    var filtered = departments;
    
    if (type != null) {
      filtered = filtered.where((d) => d.type == type).toList();
    }
    
    if (search != null && search.isNotEmpty) {
      final searchLower = search.toLowerCase();
      filtered = filtered.where((d) =>
        d.name.toLowerCase().contains(searchLower) ||
        d.description.toLowerCase().contains(searchLower)
      ).toList();
    }
    
    return filtered;
  }

  static List<Announcement> _filterAnnouncements(
    List<Announcement> announcements, {
    int? departmentId,
    String? priority,
    String? targetAudience,
    String? search,
    bool includeExpired = false,
  }) {
    var filtered = announcements;
    
    if (departmentId != null) {
      filtered = filtered.where((a) => a.departmentId == departmentId).toList();
    }
    
    if (priority != null) {
      filtered = filtered.where((a) => a.priority == priority).toList();
    }
    
    if (targetAudience != null) {
      filtered = filtered.where((a) => 
        a.targetAudience.contains(targetAudience) || 
        a.targetAudience.contains('all')
      ).toList();
    }
    
    if (search != null && search.isNotEmpty) {
      final searchLower = search.toLowerCase();
      filtered = filtered.where((a) =>
        a.title.toLowerCase().contains(searchLower) ||
        a.content.toLowerCase().contains(searchLower)
      ).toList();
    }
    
    if (!includeExpired) {
      filtered = filtered.where((a) => !a.isExpired).toList();
    }
    
    return filtered;
  }

  static List<Concern> _filterConcerns(
    List<Concern> concerns, {
    String? status,
    String? priority,
    String? category,
    int? departmentId,
    String? search,
  }) {
    var filtered = concerns;
    
    if (status != null) {
      filtered = filtered.where((c) => c.status == status).toList();
    }
    
    if (priority != null) {
      filtered = filtered.where((c) => c.priority == priority).toList();
    }
    
    if (category != null) {
      filtered = filtered.where((c) => c.category == category).toList();
    }
    
    if (departmentId != null) {
      filtered = filtered.where((c) => c.departmentId == departmentId).toList();
    }
    
    if (search != null && search.isNotEmpty) {
      final searchLower = search.toLowerCase();
      filtered = filtered.where((c) =>
        c.title.toLowerCase().contains(searchLower) ||
        c.description.toLowerCase().contains(searchLower)
      ).toList();
    }
    
    return filtered;
  }

  // ==================== MOCK DATA FALLBACKS ====================

  static List<Department> _getMockDepartments() {
    // Return mock departments as fallback
    return [
      Department(
        id: 1,
        name: 'Information Technology',
        description: 'The Information Technology department offers comprehensive programs in computer science and technology.',
        type: 'academic',
        location: 'Building A, 2nd Floor',
        phone: '+63 2 1234-5678',
        email: 'it@bestlink.edu.ph',
        officeHours: 'Monday - Friday: 8:00 AM - 5:00 PM',
        services: ['BS Information Technology', 'Computer Programming'],
        procedures: ['Submit application form', 'Provide academic transcripts'],
      ),
      // Add more mock departments as needed
    ];
  }

  static Department? _getMockDepartmentById(int id) {
    final departments = _getMockDepartments();
    try {
      return departments.firstWhere((d) => d.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<Announcement> _getMockAnnouncements() {
    return [
      Announcement(
        id: 1,
        title: 'New Course Offering',
        content: 'We are pleased to announce a new course offering for the upcoming semester.',
        priority: 'high',
        targetAudience: ['students'],
        isActive: true,
        publishedAt: DateTime.now().subtract(const Duration(days: 1)),
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  static List<Announcement> _getMockUrgentAnnouncements() {
    return _getMockAnnouncements().where((a) => a.isUrgent).toList();
  }

  static List<Concern> _getMockConcerns() {
    return [
      Concern(
        id: 1,
        title: 'Need help with enrollment',
        description: 'I am having trouble with my enrollment process.',
        category: 'academic',
        priority: 'medium',
        status: 'pending',
        departmentId: 1,
        studentId: 1,
        isAnonymous: false,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  static Concern? _getMockConcernById(int id) {
    final concerns = _getMockConcerns();
    try {
      return concerns.firstWhere((c) => c.id == id);
    } catch (e) {
      return null;
    }
  }
}
