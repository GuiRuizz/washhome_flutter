import 'package:flutter/material.dart';

/// Central color tokens for Wash Home, the same as the web (src/styles.css).
/// Asfalto (ink navy) + Azul Wash (primary) + Faixa (signal yellow, booking
/// CTAs only). Do not use hardcoded colors in widgets; reference [AppColors].
class AppColors {
  const AppColors._();

  // Brand
  static const Color primary = Color(0xFF1D5FA6);
  static const Color primaryLight = Color(0xFF6AA6E3);
  static const Color primaryDark = Color(0xFF123F70);
  static const Color metalHighlight = Color(0xFFB9D4F0);
  static const Color ink = Color(0xFF0E1C2B);
  static const Color ink2 = Color(0xFF172A3E);
  static const Color signal = Color(0xFFFFC83D);
  static const Color signalDark = Color(0xFFF2B200);

  // Neutrals
  static const Color black = ink;
  static const Color white = Color(0xFFFFFFFF);

  // Light theme: page, card, raised control, border, text
  static const Color backgroundLight = Color(0xFFF2F5F8);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color elevatedLight = Color(0xFFE6ECF2);
  static const Color borderLight = Color(0xFFDDE3EA);
  static const Color textLight = ink;
  static const Color textSecondaryLight = Color(0xFF5B6B7F);

  // Dark theme
  static const Color backgroundDark = Color(0xFF0B1622);
  static const Color surfaceDark = Color(0xFF112131);
  static const Color surfaceDarkElevated = Color(0xFF172A3E);
  static const Color borderDark = Color(0xFF23384F);
  static const Color textDark = Color(0xFFEEF3F8);
  static const Color textSecondaryDark = Color(0xFF93A4B8);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);

  // Transparent helpers
  static const Color transparent = Color(0x00000000);

  /// Primary as text/icon: the light tint reads better on dark surfaces.
  static Color primaryOn(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? primaryLight : primary;
}
