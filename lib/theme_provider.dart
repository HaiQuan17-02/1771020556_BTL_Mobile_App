import 'package:flutter/material.dart';
import 'repositories/local_storage.dart';

/// Quản lý trạng thái Light/Dark theme cho toàn bộ ứng dụng
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;

  ThemeProvider() {
    final saved = LocalStorage.getTheme();
    if (saved != null) {
      _themeMode = saved ? ThemeMode.dark : ThemeMode.light;
    }
  }

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    LocalStorage.saveTheme(isDark);
    notifyListeners();
  }

  // ============ DARK THEME ============
  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0F172A),
    primaryColor: const Color(0xFF58CC02),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF58CC02),
      secondary: Color(0xFFFFC800),
      surface: Color(0xFF1E293B),
      error: Color(0xFFFF4B4B),
      onPrimary: Colors.white,
      onSecondary: Color(0xFF0F172A),
      onSurface: Color(0xFFF1F5F9),
    ),
    cardTheme: CardTheme(
      color: const Color(0xFF1E293B),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0, centerTitle: true,
      backgroundColor: Color(0xFF0F172A),
      foregroundColor: Color(0xFFF1F5F9),
      titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFFF1F5F9), letterSpacing: 0.5),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true, fillColor: const Color(0xFF1E293B),
      hintStyle: const TextStyle(color: Color(0xFF64748B)),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF334155), width: 1.5)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF334155), width: 1.5)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF58CC02), width: 2)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF58CC02), foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(0xFF38BDF8))),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E293B),
      selectedItemColor: Color(0xFF58CC02), unselectedItemColor: Color(0xFF64748B),
      type: BottomNavigationBarType.fixed, showUnselectedLabels: true,
      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontSize: 12),
    ),
    dividerColor: const Color(0xFF334155),
    useMaterial3: true, fontFamily: 'Arial',
  );

  // ============ LIGHT THEME ============
  static ThemeData get lightTheme => ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFF8FAFC),
    primaryColor: const Color(0xFF58CC02),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF58CC02),
      secondary: Color(0xFFFFC800),
      surface: Colors.white,
      error: Color(0xFFEF4444),
      onPrimary: Colors.white,
      onSecondary: Color(0xFF0F172A),
      onSurface: Color(0xFF0F172A),
    ),
    cardTheme: CardTheme(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    appBarTheme: const AppBarTheme(
      elevation: 0, centerTitle: true,
      backgroundColor: Color(0xFFF8FAFC),
      foregroundColor: Color(0xFF0F172A),
      titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Color(0xFF0F172A), letterSpacing: 0.5),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true, fillColor: Colors.white,
      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1.5)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFF58CC02), width: 2)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF58CC02), foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(style: TextButton.styleFrom(foregroundColor: const Color(0xFF0EA5E9))),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFF58CC02), unselectedItemColor: Color(0xFF94A3B8),
      type: BottomNavigationBarType.fixed, showUnselectedLabels: true,
      selectedLabelStyle: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      unselectedLabelStyle: TextStyle(fontSize: 12),
    ),
    dividerColor: const Color(0xFFE2E8F0),
    useMaterial3: true, fontFamily: 'Arial',
  );
}

/// Extension tiện ích để truy cập màu custom theo theme
extension AppColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  // Layout
  Color get bgPrimary => isDark ? const Color(0xFF0F172A) : const Color(0xFFF8FAFC);
  Color get cardBg => isDark ? const Color(0xFF1E293B) : Colors.white;
  Color get cardBgElevated => isDark ? const Color(0xFF283548) : const Color(0xFFF1F5F9);
  Color get borderColor => isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0);

  // Text
  Color get textPrimary => isDark ? const Color(0xFFF1F5F9) : const Color(0xFF0F172A);
  Color get textSecondary => isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B);
  Color get textHint => isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8);

  // Input
  Color get inputBg => isDark ? const Color(0xFF1E293B) : Colors.white;

  // Accent colors
  Color get accentGreen => const Color(0xFF58CC02);
  Color get accentYellow => const Color(0xFFFFC800);
  Color get accentBlue => isDark ? const Color(0xFF38BDF8) : const Color(0xFF0EA5E9);
  Color get accentRed => isDark ? const Color(0xFFF87171) : const Color(0xFFEF4444);
  Color get accentPurple => isDark ? const Color(0xFFC084FC) : const Color(0xFFA855F7);
  Color get accentOrange => isDark ? const Color(0xFFFB923C) : const Color(0xFFF97316);
}
