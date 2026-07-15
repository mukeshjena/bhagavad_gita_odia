/// Theme state management using Riverpod.
///
/// Manages [ThemeMode] (system/light/dark) and font size,
/// persisting user preferences via SharedPreferences.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

// ── Theme Mode Provider ───────────────────────────────────────

/// Provides the current [ThemeMode] and persists changes.
final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier();
});

/// Notifier that manages theme mode state and persistence.
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier() : super(ThemeMode.system);

  /// Loads the saved theme mode from SharedPreferences.
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(AppConstants.keyThemeMode) ?? 0;
    state = ThemeMode.values[themeIndex.clamp(0, ThemeMode.values.length - 1)];
  }

  /// Sets and persists the theme mode.
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(AppConstants.keyThemeMode, mode.index);
  }
}

// ── Font Size Provider ────────────────────────────────────────

/// Provides the current font size and persists changes.
final fontSizeProvider =
    StateNotifierProvider<FontSizeNotifier, double>((ref) {
  return FontSizeNotifier();
});

/// Notifier that manages font size state and persistence.
class FontSizeNotifier extends StateNotifier<double> {
  FontSizeNotifier() : super(AppConstants.defaultFontSize);

  /// Loads the saved font size from SharedPreferences.
  Future<void> loadFontSize() async {
    final prefs = await SharedPreferences.getInstance();
    final size =
        prefs.getDouble(AppConstants.keyFontSize) ?? AppConstants.defaultFontSize;
    state = size;
  }

  /// Sets and persists the font size.
  Future<void> setFontSize(double size) async {
    state = size;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(AppConstants.keyFontSize, size);
  }
}
