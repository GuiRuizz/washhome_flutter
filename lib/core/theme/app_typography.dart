import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Archivo, as on the web. Headings that carry the brand use the "display"
/// styles: heavy weight and tight tracking.
class AppTypography {
  const AppTypography._();

  // shortcut: the web widens display headings (font-stretch 118%); google_fonts
  // ships static Archivo, so the width axis is left out. Bundle the variable
  // font if the expanded cut is wanted.
  static TextTheme textTheme(Color primaryText, Color secondaryText) {
    final base = GoogleFonts.archivoTextTheme();
    TextStyle? display(TextStyle? s, double size) => s?.copyWith(
          fontSize: size,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.02 * size,
          color: primaryText,
          height: 1.15,
        );
    return base.copyWith(
      displayLarge: display(base.displayLarge, 32),
      headlineMedium: display(base.headlineMedium, 28),
      headlineSmall: display(base.headlineSmall, 24),
      titleLarge: base.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: primaryText,
        height: 1.25,
      ),
      titleMedium: base.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: primaryText,
        height: 1.3,
      ),
      titleSmall: base.titleSmall?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primaryText,
        height: 1.3,
      ),
      bodyLarge: base.bodyLarge?.copyWith(fontSize: 16, color: primaryText, height: 1.5),
      bodyMedium: base.bodyMedium?.copyWith(fontSize: 14, color: primaryText, height: 1.45),
      bodySmall: base.bodySmall?.copyWith(fontSize: 13, color: secondaryText, height: 1.4),
      labelLarge: base.labelLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0,
        color: primaryText,
      ),
      labelMedium: base.labelMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.w500, color: secondaryText),
      labelSmall: base.labelSmall?.copyWith(fontSize: 12, fontWeight: FontWeight.w500, color: secondaryText),
    );
  }
}
