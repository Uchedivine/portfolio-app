// lib/theme_notifier.dart
import 'package:flutter/material.dart';

class ThemeNotifier with ChangeNotifier {
  late ThemeData _themeData;
  bool _isDarkMode = false;

  ThemeNotifier() {
    _themeData = _lightTheme; // Default theme
  }

  ThemeData get getTheme => _themeData;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    if (_isDarkMode) {
      _themeData = _lightTheme;
      _isDarkMode = false;
    } else {
      _themeData = _darkTheme;
      _isDarkMode = true;
    }
    notifyListeners();
  }

  // 🌞 LIGHT THEME 
  final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF6C63FF), // Purple-blue
      secondary: Color(0xFFFF6F61), // Coral-orange
      surface: Color(0xFFFFFFFF),
      background: Color(0xFFF5F6FA),
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F6FA),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF6C63FF),
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.black87),
      titleLarge: TextStyle(fontWeight: FontWeight.bold),
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: Color(0xFFE4E6F1),
      labelStyle: TextStyle(color: Colors.black87),
    ),
    useMaterial3: true,
  );

  // 🌚 DARK THEME 
  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF00ADB5), // Cyan/teal
      secondary: Color(0xFFBB86FC), // Purple accent
      surface: Color(0xFF1E1E2E),
      background: Color(0xFF121212),
    ),
    scaffoldBackgroundColor: const Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1E1E2E),
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white70),
      titleLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: Color(0xFF2A2A3C),
      labelStyle: TextStyle(color: Colors.white70),
    ),
    useMaterial3: true,
  );
}
