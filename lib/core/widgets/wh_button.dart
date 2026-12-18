import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// primary: blue fill. signal: yellow fill, only for booking CTAs (as on the
/// web). secondary: outlined. text: no fill. destructive: red tint.
enum WHButtonStyle { primary, signal, secondary, text, destructive }

class WHButton extends StatelessWidget {
  const WHButton({
    super.key,
    required this.label,
    this.onPressed,
    this.style = WHButtonStyle.primary,
    this.icon,
    this.loading = false,
    this.expanded = true,
    this.height = 48,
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
      WHButtonStyle.signal => AppColors.ink,
      WHButtonStyle.secondary => theme.colorScheme.onSurface,
      WHButtonStyle.text => AppColors.primaryOn(context),
      WHButtonStyle.destructive => AppColors.error,
    };

    Widget content = SizedBox(
      height: height,
      width: expanded ? double.infinity : null,
      child: Material(
        color: AppColors.transparent,
        borderRadius: BorderRadius.circular(AppTheme.radiusControl),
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
                        Flexible(
                          child: Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: foreground,
                              fontWeight: FontWeight.w600,
                            ),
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
    final radius = BorderRadius.circular(AppTheme.radiusControl);
    final shadow = [BoxShadow(color: AppColors.ink.withValues(alpha: 0.06), blurRadius: 2, offset: const Offset(0, 1))];
    // Disabled buttons fade like the web (opacity 50%) instead of turning grey.
    double a(double alpha) => enabled ? alpha : alpha * 0.5;
    switch (style) {
      case WHButtonStyle.primary:
        return BoxDecoration(color: AppColors.primary.withValues(alpha: a(1)), borderRadius: radius, boxShadow: shadow);
      case WHButtonStyle.signal:
        return BoxDecoration(color: AppColors.signal.withValues(alpha: a(1)), borderRadius: radius, boxShadow: shadow);
      case WHButtonStyle.secondary:
        return BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
          borderRadius: radius,
          border: Border.all(color: (isDark ? AppColors.borderDark : AppColors.borderLight).withValues(alpha: a(1))),
        );
      case WHButtonStyle.text:
        return const BoxDecoration();
      case WHButtonStyle.destructive:
        return BoxDecoration(color: AppColors.error.withValues(alpha: a(0.1)), borderRadius: radius);
    }
  }
}
