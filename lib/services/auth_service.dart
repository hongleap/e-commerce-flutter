import '../core/constants/api_constants.dart';
import '../models/user_model.dart';
import 'api_service.dart';
import 'storage_service.dart';

// Auth Service - Handles authentication operations
class AuthService {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  // Login
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      // Backend response format: { success: true, data: { user: {...}, accessToken: "...", refreshToken: "..." } }
      final data = response.data;
      
      if (data['success'] == true) {
        final userData = data['data']['user'];
        final token = data['data']['accessToken'];
        final refreshToken = data['data']['refreshToken'];

        // Save tokens and user data
        await _storageService.saveToken(token);
        if (refreshToken != null) {
          await _storageService.saveRefreshToken(refreshToken);
        }
        
        final user = User.fromJson(userData);
        await _storageService.saveUser(user);

        return {
          'success': true,
          'message': data['message'] ?? 'Login successful',
          'user': user,
          'token': token,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Login failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  // Register
  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String password,
    String? phone,
    String? address,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.register,
        data: {
          'name': name,
          'email': email,
          'password': password,
          'confirmPassword': password, // Backend requires confirmPassword
          if (phone != null) 'phone': phone,
          if (address != null) 'address': address,
        },
      );

      // Backend response format: { success: true, data: { user: {...}, accessToken: "...", refreshToken: "..." } }
      final data = response.data;

      if (data['success'] == true) {
        final userData = data['data']['user'];
        final token = data['data']['accessToken'];
        final refreshToken = data['data']['refreshToken'];

        // Save tokens and user data
        await _storageService.saveToken(token);
        if (refreshToken != null) {
          await _storageService.saveRefreshToken(refreshToken);
        }
        
        final user = User.fromJson(userData);
        await _storageService.saveUser(user);

        return {
          'success': true,
          'message': data['message'] ?? 'Registration successful',
          'user': user,
          'token': token,
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Registration failed',
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      // Call logout endpoint (optional - backend may want to invalidate token)
      await _apiService.post(ApiConstants.logout);
    } catch (e) {
      print('Logout API call failed: $e');
    } finally {
      // Clear local storage regardless of API call result
      await _storageService.clearAll();
    }
  }

  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    return await _storageService.isLoggedIn();
  }

  // Get current user
  Future<User?> getCurrentUser() async {
    return await _storageService.getUser();
  }

  // Auto login - check if token exists
  Future<Map<String, dynamic>> autoLogin() async {
    try {
      final token = await _storageService.getToken();
      final user = await _storageService.getUser();

      if (token != null && user != null) {
        return {
          'success': true,
          'user': user,
          'token': token,
        };
      }

      return {
        'success': false,
        'message': 'No saved credentials',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }

  // Refresh access token
  Future<Map<String, dynamic>> refreshAccessToken() async {
    try {
      final refreshToken = await _storageService.getRefreshToken();
      
      if (refreshToken == null) {
        return {
          'success': false,
          'message': 'No refresh token available',
        };
      }

      final response = await _apiService.post(
        ApiConstants.refreshToken,
        data: {
          'refreshToken': refreshToken,
        },
      );

      final data = response.data;
      
      if (data['success'] == true) {
        final newAccessToken = data['data']['accessToken'];
        final newRefreshToken = data['data']['refreshToken'];

        await _storageService.saveToken(newAccessToken);
        if (newRefreshToken != null) {
          await _storageService.saveRefreshToken(newRefreshToken);
        }

        return {
          'success': true,
          'token': newAccessToken,
        };
      }

      return {
        'success': false,
        'message': 'Token refresh failed',
      };
    } catch (e) {
      return {
        'success': false,
        'message': e.toString(),
      };
    }
  }
}
