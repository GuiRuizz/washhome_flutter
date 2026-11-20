import 'package:flutter/material.dart';

/// Central color tokens for Wash Home.
/// Do not use hardcoded colors in widgets; always reference [AppColors].
class AppColors {
  const AppColors._();

  // Brand / primary
  static const Color primary = Color(0xFF2E6DA4);
  static const Color primaryLight = Color(0xFF6FA3D8);
  static const Color primaryDark = Color(0xFF1B3F66);
  static const Color metalHighlight = Color(0xFFB9D4F0);

  // Neutrals
  static const Color black = Color(0xFF0A0A0B);
  static const Color white = Color(0xFFFFFFFF);

  // Light surfaces
  static const Color surfaceLight = Color(0xFFF4F6F8);
  static const Color borderLight = Color(0xFFE2E6EA);
  static const Color textSecondaryLight = Color(0xFF6B7280);

  // Dark surfaces
  static const Color surfaceDark = Color(0xFF141518);
  static const Color surfaceDarkElevated = Color(0xFF1C1E22);
  static const Color borderDark = Color(0xFF2A2D33);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);

  // Semantic
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Transparent helpers
  static const Color transparent = Color(0x00000000);
}
