import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';

enum WHButtonStyle { primary, secondary, text, destructive }

class WHButton extends StatelessWidget {
  const WHButton({
    super.key,
    required this.label,
    this.onPressed,
    this.style = WHButtonStyle.primary,
    this.icon,
    this.loading = false,
    this.expanded = true,
    this.height = 56,
  });

  final String label;
  final VoidCallback? onPressed;
  final WHButtonStyle style;
  final Widget? icon;
  final bool loading;
  final bool expanded;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final enabled = onPressed != null && !loading;
    final foreground = switch (style) {
      WHButtonStyle.primary => AppColors.white,
      WHButtonStyle.secondary => theme.colorScheme.onSurface,
      WHButtonStyle.text => AppColors.primary,
      WHButtonStyle.destructive => AppColors.error,
    };

    Widget content = SizedBox(
      height: height,
      width: expanded ? double.infinity : null,
      child: Material(
        color: AppColors.transparent,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: _decoration(theme, enabled),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Center(
              child: loading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: foreground,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (icon != null) ...[
                          icon!,
                          const SizedBox(width: 10),
                        ],
                        Text(
                          label,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: foreground,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );

    return Semantics(
      // Own node: inside a card it must stay a separate, tappable button.
      container: true,
      button: true,
      enabled: enabled,
      label: label,
      child: content,
    );
  }

  BoxDecoration _decoration(ThemeData theme, bool enabled) {
    final isDark = theme.brightness == Brightness.dark;
    switch (style) {
      case WHButtonStyle.primary:
        return BoxDecoration(
          gradient: enabled ? AppGradients.metal : null,
          color: enabled ? null : (isDark ? AppColors.borderDark : AppColors.borderLight),
          borderRadius: BorderRadius.circular(14),
        );
      case WHButtonStyle.secondary:
        return BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: enabled
                ? (isDark ? AppColors.borderDark : AppColors.borderLight)
                : (isDark ? AppColors.surfaceDarkElevated : AppColors.surfaceLight),
          ),
        );
      case WHButtonStyle.text:
        return const BoxDecoration();
      case WHButtonStyle.destructive:
        return BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.error.withValues(alpha: enabled ? 0.6 : 0.2)),
        );
    }
  }
}
