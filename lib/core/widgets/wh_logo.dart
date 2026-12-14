import 'package:flutter/material.dart';

/// Brand mark (yellow square with the car) plus the "Wash Home" wordmark;
/// the full artwork on dark backgrounds, as in the web app.
class WHLogo extends StatelessWidget {
  const WHLogo({super.key, this.compact = false, this.onDark = false});

  final bool compact;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    if (onDark && !compact) {
      return Image.asset('assets/images/logo.png', height: 48, semanticLabel: 'Wash Home');
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/logo-mark.png',
          width: 44,
          height: 44,
          semanticLabel: compact ? 'Wash Home' : null,
        ),
        if (!compact) ...[
          const SizedBox(width: 12),
          Text(
            'Wash Home',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
          ),
        ],
      ],
    );
  }
}
