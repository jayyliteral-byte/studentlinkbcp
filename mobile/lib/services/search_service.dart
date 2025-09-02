class SearchService {
  static final SearchService _instance = SearchService._internal();
  factory SearchService() => _instance;
  SearchService._internal();

  // Search through academic departments
  List<Map<String, dynamic>> searchDepartments(
    List<Map<String, dynamic>> departments,
    String query,
  ) {
    if (query.isEmpty) return departments;
    
    final lowercaseQuery = query.toLowerCase();
    return departments.where((department) {
      final title = (department['title'] as String).toLowerCase();
      final description = (department['description'] as String).toLowerCase();
      
      return title.contains(lowercaseQuery) || 
             description.contains(lowercaseQuery);
    }).toList();
  }

  // Search through student services
  List<Map<String, dynamic>> searchServices(
    List<Map<String, dynamic>> services,
    String query,
  ) {
    if (query.isEmpty) return services;
    
    final lowercaseQuery = query.toLowerCase();
    return services.where((service) {
      final title = (service['title'] as String).toLowerCase();
      final description = (service['description'] as String).toLowerCase();
      
      return title.contains(lowercaseQuery) || 
             description.contains(lowercaseQuery);
    }).toList();
  }

  // Search through announcements
  List<Map<String, dynamic>> searchAnnouncements(
    List<Map<String, dynamic>> announcements,
    String query,
  ) {
    if (query.isEmpty) return announcements;
    
    final lowercaseQuery = query.toLowerCase();
    return announcements.where((announcement) {
      final title = (announcement['title'] as String).toLowerCase();
      final description = (announcement['description'] as String).toLowerCase();
      final category = (announcement['category'] as String).toLowerCase();
      
      return title.contains(lowercaseQuery) || 
             description.contains(lowercaseQuery) ||
             category.contains(lowercaseQuery);
    }).toList();
  }

  // Combined search across all content
  Map<String, dynamic> searchAll({
    required List<Map<String, dynamic>> departments,
    required List<Map<String, dynamic>> services,
    required List<Map<String, dynamic>> announcements,
    required String query,
  }) {
    return {
      'departments': searchDepartments(departments, query),
      'services': searchServices(services, query),
      'announcements': searchAnnouncements(announcements, query),
      'hasResults': query.isNotEmpty && (
        searchDepartments(departments, query).isNotEmpty ||
        searchServices(services, query).isNotEmpty ||
        searchAnnouncements(announcements, query).isNotEmpty
      ),
    };
  }

  // Get search suggestions based on partial query
  List<String> getSearchSuggestions(String query) {
    if (query.length < 2) return [];
    
    final suggestions = <String>[];
    final lowercaseQuery = query.toLowerCase();
    
    // Common department/service keywords
    final keywords = [
      'information technology',
      'hospitality management',
      'business administration',
      'guidance and counseling',
      'health services',
      'registrar',
      'cashier',
      'scholarship',
      'academic',
      'student affairs',
      'campus ministry',
      'career placement',
    ];
    
    for (final keyword in keywords) {
      if (keyword.contains(lowercaseQuery)) {
        suggestions.add(keyword);
      }
    }
    
    return suggestions.take(5).toList();
  }
}
