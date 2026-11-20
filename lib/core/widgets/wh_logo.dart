import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';

/// Wordmark used on splash, auth and design system.
class WHLogo extends StatelessWidget {
  const WHLogo({super.key, this.compact = false, this.onDark = false});

  final bool compact;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final color = onDark ? AppColors.white : AppColors.primary;
    final secondary = onDark ? AppColors.metalHighlight : AppColors.primaryDark;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            gradient: AppGradients.metal,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(PhosphorIcons.drop, color: AppColors.white, size: 24),
        ),
        if (!compact) ...[
          const SizedBox(width: 12),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Wash ',
                  style: (onDark ? Theme.of(context).textTheme.displayLarge : null)
                          ?.copyWith(color: color, fontSize: 28, fontWeight: FontWeight.w700) ??
                      TextStyle(
                        color: color,
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.5,
                        fontFamily: 'Inter',
                      ),
                ),
                TextSpan(
                  text: 'Home',
                  style: TextStyle(
                    color: secondary,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
