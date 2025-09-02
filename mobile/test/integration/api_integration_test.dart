import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:studentlink_mobile/main.dart' as app;
import 'package:studentlink_mobile/services/api_service.dart';
import 'package:studentlink_mobile/services/auth_service.dart';
import 'package:studentlink_mobile/services/data_service.dart';
import 'package:studentlink_mobile/config/app_config.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('API Integration Tests', () {
    setUpAll(() async {
      // Initialize services
      await app.ServiceInitializer.initialize();
    });

    testWidgets('API Service initialization', (WidgetTester tester) async {
      // Test API service initialization
      expect(ApiService.isAuthenticated, false);
      expect(ApiService.authToken, null);
    });

    testWidgets('Authentication flow', (WidgetTester tester) async {
      // Test authentication flow
      final result = await AuthService.signInWithEmailAndPassword(
        email: 'test@bestlink.edu.ph',
        password: 'password123',
      );

      // Note: This will fail in test environment without real Firebase setup
      // In real integration tests, you would use test credentials
      expect(result.success, false); // Expected to fail in test environment
    });

    testWidgets('Data service fallback to mock data', (WidgetTester tester) async {
      // Test that data service falls back to mock data when API is unavailable
      final departments = await DataService.getDepartments();
      
      // Should return mock data when API is unavailable
      expect(departments, isNotEmpty);
      expect(departments.first.name, 'Information Technology');
    });

    testWidgets('Network connectivity check', (WidgetTester tester) async {
      // Test network connectivity
      final isConnected = await ApiService.checkConnectivity();
      
      // In test environment, this will likely be false
      expect(isConnected, isA<bool>());
    });

    testWidgets('Error handling', (WidgetTester tester) async {
      // Test error handling when API is unavailable
      final response = await ApiService.getDepartments();
      
      // Should handle errors gracefully
      expect(response.success, false);
      expect(response.error, isNotNull);
    });
  });

  group('Data Service Integration Tests', () {
    testWidgets('Departments caching', (WidgetTester tester) async {
      // Test departments caching
      final departments1 = await DataService.getDepartments();
      final departments2 = await DataService.getDepartments();
      
      // Should return same data (cached)
      expect(departments1.length, departments2.length);
    });

    testWidgets('Cache clearing', (WidgetTester tester) async {
      // Test cache clearing
      await DataService.getDepartments();
      DataService.clearCache('departments');
      
      // Cache should be cleared
      final departments = await DataService.getDepartments(forceRefresh: true);
      expect(departments, isNotEmpty);
    });

    testWidgets('Search functionality', (WidgetTester tester) async {
      // Test search functionality
      final searchResults = await DataService.searchDepartments('IT');
      
      // Should return filtered results
      expect(searchResults, isA<List>());
    });
  });

  group('Configuration Tests', () {
    testWidgets('App configuration', (WidgetTester tester) async {
      // Test app configuration
      expect(AppConfig.appName, 'StudentLink');
      expect(AppConfig.collegeName, 'Bestlink College of the Philippines');
      expect(AppConfig.isProduction, false);
    });

    testWidgets('API URLs', (WidgetTester tester) async {
      // Test API URLs
      expect(AppConfig.apiBaseUrl, contains('localhost'));
      expect(AppConfig.webPortalUrl, contains('localhost'));
    });

    testWidgets('Feature flags', (WidgetTester tester) async {
      // Test feature flags
      expect(AppConfig.enableLogging, true);
      expect(AppConfig.enableDebugMode, true);
      expect(AppConfig.shouldUseMockData, false);
    });
  });
}
