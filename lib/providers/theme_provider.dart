import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/storage_service.dart';

// Theme Notifier - Manages dark/light theme
class ThemeNotifier extends StateNotifier<ThemeMode> {
  final StorageService _storageService = StorageService();

  ThemeNotifier() : super(ThemeMode.light) {
    _loadTheme();
  }

  // Load theme from storage
  Future<void> _loadTheme() async {
    final isDark = await _storageService.getThemeMode();
    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  // Toggle theme
  Future<void> toggleTheme() async {
    final isDark = state == ThemeMode.dark;
    state = isDark ? ThemeMode.light : ThemeMode.dark;
    await _storageService.saveThemeMode(!isDark);
  }

  // Set theme explicitly
  Future<void> setTheme(ThemeMode mode) async {
    state = mode;
    await _storageService.saveThemeMode(mode == ThemeMode.dark);
  }
}

// Theme Provider
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});
