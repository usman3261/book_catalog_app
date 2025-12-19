// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod/riverpod.dart'; // CRITICAL: Contains StateNotifier definition
import '../services/theme_service.dart';

final themeService = Provider((ref) => ThemeService());

// FINAL FIX: StateNotifierProvider requires two types: Notifier, State
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>(
      (ref) => ThemeModeNotifier(ref.read(themeService)),
);

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final ThemeService _themeService;

  // Constructor uses super() to set the initial state
  ThemeModeNotifier(this._themeService) : super(ThemeMode.system) {
    _loadTheme();
  }

  // Load theme preference on startup
  void _loadTheme() async {
    // 'state' is the property that holds and notifies the new ThemeMode
    state = await _themeService.getTheme();
  }

  // Set and save the new theme preference
  void setTheme(ThemeMode mode) async {
    // Setting 'state' automatically updates UI and notifies listeners (main.dart)
    state = mode;
    await _themeService.saveTheme(mode);
  }
}