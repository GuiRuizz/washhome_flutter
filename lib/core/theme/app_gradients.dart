import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppGradients {
  const AppGradients._();

  /// Subtle shimmer base for loaders.
  static const LinearGradient shimmerDark = LinearGradient(
    colors: [AppColors.surfaceDarkElevated, AppColors.borderDark, AppColors.surfaceDarkElevated],
  );

  static const LinearGradient shimmerLight = LinearGradient(
    colors: [AppColors.elevatedLight, AppColors.borderLight, AppColors.elevatedLight],
  );
}
