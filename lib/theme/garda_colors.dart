import 'package:flutter/material.dart';

class GardaColors {
  static const Color bg = Color(0xFF141414);
  static const Color surfaceTop = Color(0xFF333333);
  static const Color surfaceBottom = Color(0xFF141414);
  static const Color cardFlat = Color(0xFF1E1E1E);
  static const Color border = Color(0xFF2E2E2E);

  static const Color primary = Color(0xFF1759E6);
  static const Color primaryLight = Color(0xFF639BFF);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textMuted = Color(0xFF6B7280);

  static const Color success = Color(0xFF34D399);
  static const Color warning = Color(0xFFFBBF24);

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [surfaceTop, surfaceBottom],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [primary, primaryLight],
  );
}