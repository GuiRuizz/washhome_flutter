import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  const AppGradients._();

  /// Signature metallic blue gradient used for primary CTA, splash and highlights.
  static const LinearGradient metal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.primaryDark,
      AppColors.primary,
      AppColors.primaryLight,
      AppColors.primary,
    ],
    stops: [0.0, 0.4, 0.6, 1.0],
  );

  static const LinearGradient metalHorizontal = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [
      AppColors.primaryDark,
      AppColors.primary,
      AppColors.primaryLight,
    ],
  );

  /// Subtle shimmer base for loaders on dark surfaces.
  static const LinearGradient shimmerDark = LinearGradient(
    colors: [
      AppColors.surfaceDarkElevated,
      AppColors.borderDark,
      AppColors.surfaceDarkElevated,
    ],
  );

  static const LinearGradient shimmerLight = LinearGradient(
    colors: [
      AppColors.surfaceLight,
      AppColors.borderLight,
      AppColors.surfaceLight,
    ],
  );
}
