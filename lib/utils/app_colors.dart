import 'package:flutter/material.dart';

/// Centralized color palette for Magic English app
/// Satisfies NFR2 (Tính Khả dụng: Giao diện sạch sẽ, đẹp gọn)
class AppColors {
  AppColors._(); // Private constructor

  static const Color primary = Colors.teal;
  static const Color background = Color(0xFFFAFAFA); // grey[50]
  static const Color error = Colors.red;
  static const Color warning = Colors.orange;
  static const Color achievement = Colors.amber;
  static const Color textPrimary = Colors.black87;
  static const Color textSecondary = Colors.grey;
}
