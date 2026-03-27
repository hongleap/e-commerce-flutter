import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

// Auth State
class AuthState {
  final bool isLoading;
  final bool isAuthenticated;
  final User? user;
  final String? error;

  AuthState({
    this.isLoading = false,
    this.isAuthenticated = false,
    this.user,
    this.error,
  });

  AuthState copyWith({
    bool? isLoading,
    bool? isAuthenticated,
    User? user,
    String? error,
  }) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

// Auth Notifier - Manages authentication state
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _authService = AuthService();

  AuthNotifier() : super(AuthState()) {
    checkAuthStatus();
  }

  // Check if user is already logged in (auto-login)
  Future<void> checkAuthStatus() async {
    state = state.copyWith(isLoading: true);
    final result = await _authService.autoLogin();
    
    if (result['success']) {
      state = AuthState(
        isLoading: false,
        isAuthenticated: true,
        user: result['user'],
      );
    } else {
      state = AuthState(
        isLoading: false,
        isAuthenticated: false,
      );
    }
  }

  // Login
  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    final result = await _authService.login(email: email, password: password);
    
    if (result['success']) {
      state = AuthState(
        isLoading: false,
        isAuthenticated: true,
        user: result['user'],
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result['message'],
      );
      return false;
    }
  }

  // Register
  Future<bool> register(String name, String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    
    final result = await _authService.register(
      name: name,
      email: email,
      password: password,
    );
    
    if (result['success']) {
      state = AuthState(
        isLoading: false,
        isAuthenticated: true,
        user: result['user'],
      );
      return true;
    } else {
      state = state.copyWith(
        isLoading: false,
        error: result['message'],
      );
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    await _authService.logout();
    state = AuthState(
      isLoading: false,
      isAuthenticated: false,
      user: null,
    );
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});
