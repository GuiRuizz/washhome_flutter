import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class WHChip extends StatelessWidget {
  const WHChip({
    super.key,
    required this.label,
    this.selected = false,
    this.enabled = true,
    this.onSelected,
    this.icon,
    this.sublabel,
  });

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback? onSelected;
  final IconData? icon;

  /// Second line under a large [label] (e.g. a date tile: "14" / "SEG"). The chip
  /// then fills the size its parent gives it, with the text centered.
  final String? sublabel;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final background = selected
        ? AppColors.primary
        : (isDark ? AppColors.surfaceDark : AppColors.surfaceLight);
    final foreground = selected
        ? AppColors.white
        : enabled
        ? Theme.of(context).colorScheme.onSurface
        : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.38);

    return Semantics(
      selected: selected,
      enabled: enabled,
      button: true,
      label: sublabel == null ? label : '$label $sublabel',
      child: Material(
        color: AppColors.transparent,
        borderRadius: BorderRadius.circular(AppTheme.radiusControl),
        child: InkWell(
          onTap: enabled ? onSelected : null,
          borderRadius: BorderRadius.circular(AppTheme.radiusControl),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: sublabel == null
                ? const EdgeInsets.symmetric(horizontal: 14, vertical: 10)
                : const EdgeInsets.all(6),
            alignment: sublabel == null ? null : Alignment.center,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(AppTheme.radiusControl),
              border: Border.all(
                color: selected
                    ? AppColors.primary
                    : (isDark ? AppColors.borderDark : AppColors.borderLight),
              ),
            ),
            child: sublabel != null
                ? ExcludeSemantics(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: foreground,
                                fontWeight: FontWeight.w700,
                                height: 1.1,
                              ),
                        ),
                        Text(
                          sublabel!,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: foreground,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                        ),
                      ],
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: 18, color: foreground),
                        const SizedBox(width: 6),
                      ],
                      Text(
                        label,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(
                              color: foreground,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
