/// Light theme configuration for the Bhagavad Gita app.
///
/// Uses warm, parchment-like colors inspired by traditional book reading.
/// Background: #FFFDF8 (warm white), Primary: #D97706 (saffron/amber).
library;

import 'package:flutter/material.dart';

/// Creates the light [ThemeData] for the application.
ThemeData buildLightTheme(double fontSize) {
  const background = Color(0xFFFFFDF8);
  const surface = Color(0xFFFFFFFF);
  const primary = Color(0xFFD97706);
  const textColor = Color(0xFF1F2937);
  const onPrimary = Color(0xFFFFFFFF);

  final colorScheme = ColorScheme.light(
    primary: primary,
    onPrimary: onPrimary,
    secondary: primary.withValues(alpha: 0.8),
    onSecondary: onPrimary,
    surface: surface,
    onSurface: textColor,
    error: const Color(0xFFB00020),
    onError: onPrimary,
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
    fontFamily: null, // Use system default (supports Odia)

    // ── AppBar ─────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      foregroundColor: textColor,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: textColor,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // ── Card ───────────────────────────────────────────────
    cardTheme: CardThemeData(
      color: surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: textColor.withValues(alpha: 0.08)),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
    ),

    // ── ListTile ───────────────────────────────────────────
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    ),

    // ── Text ───────────────────────────────────────────────
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: textColor,
        fontSize: fontSize + 10,
        fontWeight: FontWeight.w700,
        height: 1.4,
      ),
      headlineMedium: TextStyle(
        color: textColor,
        fontSize: fontSize + 6,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      headlineSmall: TextStyle(
        color: textColor,
        fontSize: fontSize + 2,
        fontWeight: FontWeight.w600,
        height: 1.4,
      ),
      titleLarge: TextStyle(
        color: textColor,
        fontSize: fontSize + 2,
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      titleMedium: TextStyle(
        color: textColor,
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        height: 1.3,
      ),
      bodyLarge: TextStyle(
        color: textColor,
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        height: 1.7,
      ),
      bodyMedium: TextStyle(
        color: textColor.withValues(alpha: 0.8),
        fontSize: fontSize - 2,
        fontWeight: FontWeight.w400,
        height: 1.6,
      ),
      bodySmall: TextStyle(
        color: textColor.withValues(alpha: 0.6),
        fontSize: fontSize - 4,
        fontWeight: FontWeight.w400,
        height: 1.5,
      ),
      labelLarge: TextStyle(
        color: primary,
        fontSize: fontSize - 2,
        fontWeight: FontWeight.w600,
      ),
    ),

    // ── Bottom Navigation ──────────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: surface,
      selectedItemColor: primary,
      unselectedItemColor: textColor,
      elevation: 0,
    ),

    // ── Divider ────────────────────────────────────────────
    dividerTheme: DividerThemeData(
      color: textColor.withValues(alpha: 0.1),
      thickness: 1,
    ),

    // ── Icon ───────────────────────────────────────────────
    iconTheme: const IconThemeData(
      color: textColor,
      size: 24,
    ),

    // ── Elevated Button ────────────────────────────────────
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primary,
        foregroundColor: onPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ── Search Bar ─────────────────────────────────────────
    searchBarTheme: SearchBarThemeData(
      backgroundColor: WidgetStateProperty.all(surface),
      elevation: WidgetStateProperty.all(0),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: textColor.withValues(alpha: 0.1)),
        ),
      ),
    ),
  );
}
