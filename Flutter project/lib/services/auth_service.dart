import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:crypto/crypto.dart';

/// Local authentication service using SharedPreferences
class AuthService {
  static const String _usersKey = 'users';
  static const String _currentUserKey = 'current_user';
  
  /// User model for local storage
  static Map<String, dynamic>? _currentUser;
  
  /// Get current logged in user
  static Map<String, dynamic>? get currentUser => _currentUser;
  
  /// Check if user is logged in
  static bool get isLoggedIn => _currentUser != null;
  
  /// Get current user ID
  static String? get currentUserId => _currentUser?['id'];
  
  /// Get current user email
  static String? get currentUserEmail => _currentUser?['email'];

  /// Initialize auth service and check for existing session
  static Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final currentUserJson = prefs.getString(_currentUserKey);
    
    if (currentUserJson != null) {
      _currentUser = json.decode(currentUserJson);
    }
  }

  /// Hash password for secure storage
  static String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Generate unique user ID
  static String _generateUserId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Register new user
  static Future<Map<String, dynamic>> register({
    required String email,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing users
      final usersJson = prefs.getString(_usersKey) ?? '{}';
      final users = Map<String, dynamic>.from(json.decode(usersJson));
      
      // Check if user already exists
      if (users.containsKey(email.toLowerCase())) {
        return {
          'success': false,
          'error': 'An account already exists with this email address.',
        };
      }
      
      // Create new user
      final userId = _generateUserId();
      final hashedPassword = _hashPassword(password);
      
      final newUser = {
        'id': userId,
        'email': email.toLowerCase(),
        'password': hashedPassword,
        'createdAt': DateTime.now().toIso8601String(),
      };
      
      // Save user
      users[email.toLowerCase()] = newUser;
      await prefs.setString(_usersKey, json.encode(users));
      
      // Set as current user (auto-login after registration)
      _currentUser = {
        'id': userId,
        'email': email.toLowerCase(),
      };
      await prefs.setString(_currentUserKey, json.encode(_currentUser));
      
      return {
        'success': true,
        'user': _currentUser,
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Failed to create account. Please try again.',
      };
    }
  }

  /// Sign in user
  static Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing users
      final usersJson = prefs.getString(_usersKey) ?? '{}';
      final users = Map<String, dynamic>.from(json.decode(usersJson));
      
      // Check if user exists
      final user = users[email.toLowerCase()];
      if (user == null) {
        return {
          'success': false,
          'error': 'No account found with this email address.',
        };
      }
      
      // Verify password
      final hashedPassword = _hashPassword(password);
      if (user['password'] != hashedPassword) {
        return {
          'success': false,
          'error': 'Incorrect password.',
        };
      }
      
      // Set as current user
      _currentUser = {
        'id': user['id'],
        'email': user['email'],
      };
      await prefs.setString(_currentUserKey, json.encode(_currentUser));
      
      return {
        'success': true,
        'user': _currentUser,
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Failed to sign in. Please try again.',
      };
    }
  }

  /// Sign out user
  static Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_currentUserKey);
      _currentUser = null;
    } catch (e) {
      // Handle error silently for sign out
    }
  }

  /// Delete user account
  static Future<Map<String, dynamic>> deleteAccount() async {
    try {
      if (_currentUser == null) {
        return {
          'success': false,
          'error': 'No user is currently logged in.',
        };
      }
      
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing users
      final usersJson = prefs.getString(_usersKey) ?? '{}';
      final users = Map<String, dynamic>.from(json.decode(usersJson));
      
      // Remove user
      users.remove(_currentUser!['email']);
      await prefs.setString(_usersKey, json.encode(users));
      
      // Sign out
      await signOut();
      
      return {
        'success': true,
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Failed to delete account. Please try again.',
      };
    }
  }

  /// Change password
  static Future<Map<String, dynamic>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      if (_currentUser == null) {
        return {
          'success': false,
          'error': 'No user is currently logged in.',
        };
      }
      
      final prefs = await SharedPreferences.getInstance();
      
      // Get existing users
      final usersJson = prefs.getString(_usersKey) ?? '{}';
      final users = Map<String, dynamic>.from(json.decode(usersJson));
      
      // Get current user data
      final userData = users[_currentUser!['email']];
      if (userData == null) {
        return {
          'success': false,
          'error': 'User data not found.',
        };
      }
      
      // Verify current password
      final hashedCurrentPassword = _hashPassword(currentPassword);
      if (userData['password'] != hashedCurrentPassword) {
        return {
          'success': false,
          'error': 'Current password is incorrect.',
        };
      }
      
      // Update password
      userData['password'] = _hashPassword(newPassword);
      users[_currentUser!['email']] = userData;
      await prefs.setString(_usersKey, json.encode(users));
      
      return {
        'success': true,
      };
    } catch (e) {
      return {
        'success': false,
        'error': 'Failed to change password. Please try again.',
      };
    }
  }

  /// Clear all data (for testing/development)
  static Future<void> clearAllData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_usersKey);
      await prefs.remove(_currentUserKey);
      _currentUser = null;
    } catch (e) {
      // Handle error silently
    }
  }
}
