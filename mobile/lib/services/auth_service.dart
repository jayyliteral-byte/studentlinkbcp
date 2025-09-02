import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/app_config.dart';
import '../models/user.dart';
import 'api_service.dart';

class AuthService {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static User? _currentUser;
  static bool _isInitialized = false;

  // Initialize the auth service
  static Future<void> initialize() async {
    if (_isInitialized) return;
    
    try {
      // Listen to auth state changes
      _firebaseAuth.authStateChanges().listen((firebaseUser) {
        if (firebaseUser != null) {
          _handleFirebaseAuthStateChange(firebaseUser);
        } else {
          _handleFirebaseSignOut();
        }
      });
      
      // Check if user is already signed in
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser != null) {
        await _handleFirebaseAuthStateChange(firebaseUser);
      }
      
      _isInitialized = true;
      AppConfig.log('AuthService initialized successfully');
    } catch (e) {
      AppConfig.logError('Failed to initialize AuthService', e);
    }
  }

  // Handle Firebase auth state change
  static Future<void> _handleFirebaseAuthStateChange(User firebaseUser) async {
    try {
      // Get Firebase ID token
      final idToken = await firebaseUser.getIdToken();
      
      // Login to our backend API
      final loginResponse = await ApiService.login(idToken);
      
      if (loginResponse.success && loginResponse.data != null) {
        _currentUser = loginResponse.data!.user;
        AppConfig.log('User authenticated successfully: ${_currentUser?.email}');
      } else {
        AppConfig.logError('Failed to authenticate with backend: ${loginResponse.error}');
        await signOut();
      }
    } catch (e) {
      AppConfig.logError('Error handling Firebase auth state change', e);
      await signOut();
    }
  }

  // Handle Firebase sign out
  static Future<void> _handleFirebaseSignOut() async {
    _currentUser = null;
    await ApiService.clearTokens();
    AppConfig.log('User signed out');
  }

  // Get current user
  static User? get currentUser => _currentUser;
  
  // Check if user is authenticated
  static bool get isAuthenticated => _currentUser != null && ApiService.isAuthenticated;
  
  // Get current Firebase user
  static User? get currentFirebaseUser => _firebaseAuth.currentUser;

  // ==================== AUTHENTICATION METHODS ====================

  /// Sign in with email and password
  static Future<AuthResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      AppConfig.log('Attempting to sign in with email: $email');
      
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user != null) {
        AppConfig.log('Firebase sign in successful');
        return AuthResult.success('Sign in successful');
      } else {
        return AuthResult.error('Sign in failed');
      }
    } on FirebaseAuthException catch (e) {
      AppConfig.logError('Firebase auth error during sign in', e);
      return AuthResult.error(_getFirebaseErrorMessage(e));
    } catch (e) {
      AppConfig.logError('Unexpected error during sign in', e);
      return AuthResult.error('An unexpected error occurred');
    }
  }

  /// Register new user with email and password
  static Future<AuthResult> registerWithEmailAndPassword({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber,
    required String studentId,
    required String department,
  }) async {
    try {
      AppConfig.log('Attempting to register user with email: $email');
      
      // Create Firebase user
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (credential.user != null) {
        // Update Firebase user profile
        await credential.user!.updateDisplayName('$firstName $lastName');
        
        // Register with our backend
        final registerRequest = RegisterRequest(
          firebaseUid: credential.user!.uid,
          email: email,
          firstName: firstName,
          lastName: lastName,
          phoneNumber: phoneNumber,
          studentId: studentId,
          department: department,
        );
        
        final registerResponse = await ApiService.register(registerRequest);
        
        if (registerResponse.success) {
          AppConfig.log('User registration successful');
          return AuthResult.success('Registration successful');
        } else {
          // If backend registration fails, delete Firebase user
          await credential.user!.delete();
          return AuthResult.error(registerResponse.error ?? 'Registration failed');
        }
      } else {
        return AuthResult.error('Registration failed');
      }
    } on FirebaseAuthException catch (e) {
      AppConfig.logError('Firebase auth error during registration', e);
      return AuthResult.error(_getFirebaseErrorMessage(e));
    } catch (e) {
      AppConfig.logError('Unexpected error during registration', e);
      return AuthResult.error('An unexpected error occurred');
    }
  }

  /// Sign in with Google
  static Future<AuthResult> signInWithGoogle() async {
    try {
      AppConfig.log('Attempting to sign in with Google');
      
      // Note: You'll need to implement Google Sign-In
      // This is a placeholder for the implementation
      
      return AuthResult.error('Google Sign-In not implemented yet');
    } catch (e) {
      AppConfig.logError('Error during Google sign in', e);
      return AuthResult.error('Google Sign-In failed');
    }
  }

  /// Sign out
  static Future<AuthResult> signOut() async {
    try {
      AppConfig.log('Signing out user');
      
      await _firebaseAuth.signOut();
      await ApiService.logout();
      
      _currentUser = null;
      
      AppConfig.log('User signed out successfully');
      return AuthResult.success('Signed out successfully');
    } catch (e) {
      AppConfig.logError('Error during sign out', e);
      return AuthResult.error('Sign out failed');
    }
  }

  /// Send password reset email
  static Future<AuthResult> sendPasswordResetEmail(String email) async {
    try {
      AppConfig.log('Sending password reset email to: $email');
      
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      
      AppConfig.log('Password reset email sent successfully');
      return AuthResult.success('Password reset email sent');
    } on FirebaseAuthException catch (e) {
      AppConfig.logError('Firebase auth error during password reset', e);
      return AuthResult.error(_getFirebaseErrorMessage(e));
    } catch (e) {
      AppConfig.logError('Unexpected error during password reset', e);
      return AuthResult.error('Failed to send password reset email');
    }
  }

  /// Update user password
  static Future<AuthResult> updatePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return AuthResult.error('No user signed in');
      }
      
      AppConfig.log('Updating user password');
      
      // Re-authenticate user
      final credential = EmailAuthProvider.credential(
        email: user.email!,
        password: currentPassword,
      );
      
      await user.reauthenticateWithCredential(credential);
      
      // Update password
      await user.updatePassword(newPassword);
      
      AppConfig.log('Password updated successfully');
      return AuthResult.success('Password updated successfully');
    } on FirebaseAuthException catch (e) {
      AppConfig.logError('Firebase auth error during password update', e);
      return AuthResult.error(_getFirebaseErrorMessage(e));
    } catch (e) {
      AppConfig.logError('Unexpected error during password update', e);
      return AuthResult.error('Failed to update password');
    }
  }

  /// Update user profile
  static Future<AuthResult> updateProfile({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? studentId,
    String? department,
  }) async {
    try {
      if (!isAuthenticated) {
        return AuthResult.error('User not authenticated');
      }
      
      AppConfig.log('Updating user profile');
      
      final updateRequest = UpdateProfileRequest(
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber,
        studentId: studentId,
        department: department,
      );
      
      final response = await ApiService.updateProfile(updateRequest);
      
      if (response.success && response.data != null) {
        _currentUser = response.data;
        AppConfig.log('Profile updated successfully');
        return AuthResult.success('Profile updated successfully');
      } else {
        return AuthResult.error(response.error ?? 'Failed to update profile');
      }
    } catch (e) {
      AppConfig.logError('Error updating profile', e);
      return AuthResult.error('Failed to update profile');
    }
  }

  /// Refresh user data
  static Future<AuthResult> refreshUserData() async {
    try {
      if (!isAuthenticated) {
        return AuthResult.error('User not authenticated');
      }
      
      AppConfig.log('Refreshing user data');
      
      final response = await ApiService.getCurrentUser();
      
      if (response.success && response.data != null) {
        _currentUser = response.data;
        AppConfig.log('User data refreshed successfully');
        return AuthResult.success('User data refreshed');
      } else {
        return AuthResult.error(response.error ?? 'Failed to refresh user data');
      }
    } catch (e) {
      AppConfig.logError('Error refreshing user data', e);
      return AuthResult.error('Failed to refresh user data');
    }
  }

  // ==================== HELPER METHODS ====================

  /// Get Firebase error message
  static String _getFirebaseErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found with this email address';
      case 'wrong-password':
        return 'Incorrect password';
      case 'email-already-in-use':
        return 'An account already exists with this email address';
      case 'weak-password':
        return 'Password is too weak';
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later';
      case 'operation-not-allowed':
        return 'This sign-in method is not enabled';
      case 'invalid-credential':
        return 'Invalid credentials';
      case 'account-exists-with-different-credential':
        return 'An account already exists with a different sign-in method';
      case 'credential-already-in-use':
        return 'This credential is already associated with a different account';
      case 'invalid-verification-code':
        return 'Invalid verification code';
      case 'invalid-verification-id':
        return 'Invalid verification ID';
      case 'missing-verification-code':
        return 'Verification code is required';
      case 'missing-verification-id':
        return 'Verification ID is required';
      default:
        return e.message ?? 'Authentication failed';
    }
  }

  /// Check if email is valid
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Check if password is strong
  static bool isStrongPassword(String password) {
    return password.length >= 8;
  }

  /// Check if phone number is valid
  static bool isValidPhoneNumber(String phone) {
    return RegExp(r'^\+?[1-9]\d{1,14}$').hasMatch(phone);
  }
}

// ==================== AUTH RESULT CLASS ====================

class AuthResult {
  final bool success;
  final String message;
  final String? error;

  AuthResult._({
    required this.success,
    required this.message,
    this.error,
  });

  factory AuthResult.success(String message) {
    return AuthResult._(
      success: true,
      message: message,
    );
  }

  factory AuthResult.error(String error) {
    return AuthResult._(
      success: false,
      message: error,
      error: error,
    );
  }

  @override
  String toString() {
    return 'AuthResult(success: $success, message: $message, error: $error)';
  }
}
