import 'package:flutter/material.dart';

/// Provides the two [ThemeData] instances used by the app.
/// Rick & Morty brand colours:
///   - Portal Cyan  #00B5CC
///   - Slime Green  #97CE4C
class AppTheme {
  AppTheme._();

  static const Color _portalCyan = Color(0xFF00B5CC);
  static const Color _slimeGreen = Color(0xFF97CE4C);

  // ─── DARK ────────────────────────────────────────────────────────────────
  static final ThemeData dark = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: _portalCyan,
      secondary: _slimeGreen,
      surface: Color(0xFF1E1E32),
      background: Color(0xFF0F0F1A),
      onBackground: Colors.white,
      onSurface: Colors.white,
    ),
    scaffoldBackgroundColor: const Color(0xFF0F0F1A),
    cardTheme: CardThemeData(
      color: const Color(0xFF1E1E32),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1A1A2E),
      selectedItemColor: _portalCyan,
      unselectedItemColor: Colors.grey,
      elevation: 8,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A1A2E),
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: const IconThemeData(color: Colors.white70),
    popupMenuTheme: const PopupMenuThemeData(color: Color(0xFF1E1E32)),
  );

  // ─── LIGHT ───────────────────────────────────────────────────────────────
  static final ThemeData light = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: _portalCyan,
      secondary: _slimeGreen,
      surface: Colors.white,
      background: Color(0xFFF0F4F8),
      onBackground: Colors.black87,
      onSurface: Colors.black87,
    ),
    scaffoldBackgroundColor: const Color(0xFFF0F4F8),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: _portalCyan,
      unselectedItemColor: Colors.grey,
      elevation: 8,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black87,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: Colors.black87,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    iconTheme: const IconThemeData(color: Colors.black54),
    popupMenuTheme: const PopupMenuThemeData(color: Colors.white),
  );
}
