import 'package:firebase_core/firebase_core.dart';
import '../config/app_config.dart';
import 'api_service.dart';
import 'auth_service.dart';
import 'data_service.dart';

class ServiceInitializer {
  static bool _isInitialized = false;

  /// Initialize all services
  static Future<void> initialize() async {
    if (_isInitialized) {
      AppConfig.log('Services already initialized');
      return;
    }

    try {
      AppConfig.log('Initializing services...');

      // Initialize Firebase
      await _initializeFirebase();

      // Initialize API Service
      await _initializeApiService();

      // Initialize Auth Service
      await _initializeAuthService();

      _isInitialized = true;
      AppConfig.log('All services initialized successfully');
    } catch (e) {
      AppConfig.logError('Failed to initialize services', e);
      rethrow;
    }
  }

  /// Initialize Firebase
  static Future<void> _initializeFirebase() async {
    try {
      AppConfig.log('Initializing Firebase...');
      
      await Firebase.initializeApp();
      
      AppConfig.log('Firebase initialized successfully');
    } catch (e) {
      AppConfig.logError('Failed to initialize Firebase', e);
      rethrow;
    }
  }

  /// Initialize API Service
  static Future<void> _initializeApiService() async {
    try {
      AppConfig.log('Initializing API Service...');
      
      await ApiService.initialize();
      
      AppConfig.log('API Service initialized successfully');
    } catch (e) {
      AppConfig.logError('Failed to initialize API Service', e);
      rethrow;
    }
  }

  /// Initialize Auth Service
  static Future<void> _initializeAuthService() async {
    try {
      AppConfig.log('Initializing Auth Service...');
      
      await AuthService.initialize();
      
      AppConfig.log('Auth Service initialized successfully');
    } catch (e) {
      AppConfig.logError('Failed to initialize Auth Service', e);
      rethrow;
    }
  }

  /// Check if services are initialized
  static bool get isInitialized => _isInitialized;

  /// Reset initialization state (for testing)
  static void reset() {
    _isInitialized = false;
    AppConfig.log('Service initialization state reset');
  }
}
