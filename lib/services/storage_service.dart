import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import '../core/constants/app_constants.dart';
import '../models/user_model.dart';

// Storage Service - Handles secure storage (tokens, user data, preferences)
class StorageService {
  final _storage = const FlutterSecureStorage();

  // Save auth token
  Future<void> saveToken(String token) async {
    await _storage.write(key: AppConstants.authTokenKey, value: token);
  }

  // Get auth token
  Future<String?> getToken() async {
    return await _storage.read(key: AppConstants.authTokenKey);
  }

  // Delete auth token
  Future<void> deleteToken() async {
    await _storage.delete(key: AppConstants.authTokenKey);
  }

  // Save refresh token
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: 'refresh_token', value: token);
  }

  // Get refresh token
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: 'refresh_token');
  }

  // Delete refresh token
  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: 'refresh_token');
  }

  // Save user data
  Future<void> saveUser(User user) async {
    final userJson = jsonEncode(user.toJson());
    await _storage.write(key: AppConstants.userDataKey, value: userJson);
  }

  // Get user data
  Future<User?> getUser() async {
    final userJson = await _storage.read(key: AppConstants.userDataKey);
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  // Delete user data
  Future<void> deleteUser() async {
    await _storage.delete(key: AppConstants.userDataKey);
  }

  // Save theme mode
  Future<void> saveThemeMode(bool isDark) async {
    await _storage.write(key: AppConstants.themeKey, value: isDark.toString());
  }

  // Get theme mode
  Future<bool> getThemeMode() async {
    final theme = await _storage.read(key: AppConstants.themeKey);
    return theme == 'true';
  }

  // Clear all storage (logout)
  Future<void> clearAll() async {
    await _storage.deleteAll();
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
