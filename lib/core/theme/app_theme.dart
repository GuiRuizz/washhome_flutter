import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_typography.dart';

/// Application themes. Light and dark share the same brand tokens.
class AppTheme {
  const AppTheme._();

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  /// Corner radii, as on the web: cards, controls (buttons, inputs, chips)
  /// and sheets/dialogs.
  static const double radiusCard = 12;
  static const double radiusControl = 10;
  static const double radiusSheet = 20;

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final background = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final elevated = isDark ? AppColors.surfaceDarkElevated : AppColors.elevatedLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final secondary = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final text = isDark ? AppColors.textDark : AppColors.textLight;
    final primaryText = isDark ? AppColors.primaryLight : AppColors.primary;
    final textTheme = AppTypography.textTheme(text, secondary);

    final scheme = ColorScheme(
      brightness: brightness,
      primary: AppColors.primary,
      onPrimary: AppColors.white,
      primaryContainer: isDark ? AppColors.primaryDark : const Color(0xFFD6E6F7),
      onPrimaryContainer: isDark ? AppColors.white : AppColors.primaryDark,
      secondary: AppColors.signal,
      onSecondary: AppColors.ink,
      secondaryContainer: isDark ? AppColors.primaryDark : const Color(0xFFD6E6F7),
      onSecondaryContainer: isDark ? AppColors.white : AppColors.primaryDark,
      tertiary: AppColors.primary,
      onTertiary: AppColors.white,
      error: AppColors.error,
      onError: AppColors.white,
      errorContainer: AppColors.error.withValues(alpha: 0.12),
      onErrorContainer: AppColors.error,
      surface: surface,
      onSurface: text,
      surfaceContainerLowest: background,
      surfaceContainerLow: surface,
      surfaceContainer: surface,
      surfaceContainerHigh: elevated,
      surfaceContainerHighest: elevated,
      onSurfaceVariant: secondary,
      outline: border,
      outlineVariant: border,
      shadow: AppColors.ink,
      scrim: AppColors.ink,
      inverseSurface: isDark ? AppColors.textDark : AppColors.ink,
      onInverseSurface: isDark ? AppColors.ink : AppColors.white,
      inversePrimary: AppColors.primaryLight,
      surfaceTint: AppColors.transparent,
    );

    final buttonShape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusControl));
    OutlineInputBorder inputBorder(Color color, [double width = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusControl),
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: background,
      canvasColor: surface,
      dividerColor: border,
      splashFactory: InkSparkle.splashFactory,
      fontFamily: textTheme.bodyMedium?.fontFamily,
      iconTheme: IconThemeData(color: text, size: 24),
      iconButtonTheme: IconButtonThemeData(
        style: ButtonStyle(
          iconColor: WidgetStateProperty.all(secondary),
          minimumSize: WidgetStateProperty.all(const Size(48, 48)),
        ),
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: background,
        foregroundColor: text,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        // Page titles use the display cut, as the web's PageHeader.
        titleTextStyle: textTheme.headlineSmall?.copyWith(fontSize: 22),
        iconTheme: IconThemeData(color: text),
        actionsIconTheme: IconThemeData(color: text),
      ),
      cardTheme: CardThemeData(
        color: surface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
          side: BorderSide(color: border, width: 1),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusSheet)),
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: AppColors.transparent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(radiusSheet)),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: surface,
        hintStyle: textTheme.bodyMedium?.copyWith(color: secondary.withValues(alpha: 0.7)),
        labelStyle: textTheme.bodyMedium?.copyWith(color: secondary),
        floatingLabelStyle: textTheme.labelSmall?.copyWith(color: primaryText),
        border: inputBorder(border),
        enabledBorder: inputBorder(border),
        disabledBorder: inputBorder(border.withValues(alpha: 0.5)),
        focusedBorder: inputBorder(AppColors.primary, 1.5),
        errorBorder: inputBorder(AppColors.error),
        focusedErrorBorder: inputBorder(AppColors.error, 1.5),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
          shape: WidgetStateProperty.all(buttonShape),
          textStyle: WidgetStateProperty.all(
            textTheme.labelLarge?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
          ),
          foregroundColor: WidgetStateProperty.all(AppColors.white),
          backgroundColor: WidgetStateProperty.all(AppColors.primary),
          overlayColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.pressed) || states.contains(WidgetState.hovered)) {
              return AppColors.primaryDark.withValues(alpha: 0.4);
            }
            return null;
          }),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
          shape: WidgetStateProperty.all(buttonShape),
          elevation: WidgetStateProperty.all(0),
          backgroundColor: WidgetStateProperty.all(AppColors.primary),
          foregroundColor: WidgetStateProperty.all(AppColors.white),
          textStyle: WidgetStateProperty.all(
            textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: ButtonStyle(
          minimumSize: WidgetStateProperty.all(const Size.fromHeight(48)),
          shape: WidgetStateProperty.all(buttonShape),
          side: WidgetStateProperty.all(BorderSide(color: border)),
          foregroundColor: WidgetStateProperty.all(text),
          backgroundColor: WidgetStateProperty.all(surface),
          textStyle: WidgetStateProperty.all(
            textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          foregroundColor: WidgetStateProperty.all(primaryText),
          textStyle: WidgetStateProperty.all(textTheme.labelLarge?.copyWith(fontSize: 14)),
          shape: WidgetStateProperty.all(buttonShape),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primaryText,
        unselectedItemColor: secondary,
        selectedLabelStyle: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: textTheme.labelSmall,
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        showUnselectedLabels: true,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: AppColors.primary,
        disabledColor: elevated.withValues(alpha: 0.5),
        checkmarkColor: AppColors.white,
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusControl)),
        labelStyle: textTheme.labelMedium,
        secondaryLabelStyle: textTheme.labelMedium?.copyWith(color: AppColors.white),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.primary,
        linearTrackColor: border,
        circularTrackColor: border,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.surfaceDarkElevated : AppColors.ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: isDark ? AppColors.textDark : AppColors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radiusControl)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.white;
          return secondary;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) return AppColors.primary;
          return border;
        }),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
