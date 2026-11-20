import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../l10n/app_localizations.dart';

/// Visual-only social buttons. They are disabled and show a "coming soon" hint.
class AuthSocialButtons extends StatelessWidget {
  const AuthSocialButtons({super.key});

  void _soon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.comingSoon)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: border)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('ou', style: Theme.of(context).textTheme.bodySmall),
            ),
            Expanded(child: Divider(color: border)),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: WHButton(
                label: 'Google',
                style: WHButtonStyle.secondary,
                onPressed: () => _soon(context),
                height: 48,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: WHButton(
                label: 'Apple',
                style: WHButtonStyle.secondary,
                onPressed: () => _soon(context),
                height: 48,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
