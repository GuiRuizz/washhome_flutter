import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';

class WHShimmer extends StatelessWidget {
  const WHShimmer({super.key, required this.child, this.enabled = true});

  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark ? AppColors.surfaceDarkElevated : AppColors.elevatedLight,
      highlightColor: isDark ? AppColors.borderDark : AppColors.borderLight,
      child: child,
    );
  }
}

class WHShimmerCard extends StatelessWidget {
  const WHShimmerCard({super.key, this.height = 88});

  final double height;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: isDark ? AppGradients.shimmerDark : AppGradients.shimmerLight,
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
