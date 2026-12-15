import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// The brand's concentric "waterline" rings, drawn behind dark hero cards
/// (Waterline on the web). Decorative: hidden from screen readers.
class WHWaterline extends StatelessWidget {
  const WHWaterline({super.key, this.size = 640});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: IgnorePointer(child: CustomPaint(size: Size.square(size), painter: _RingsPainter())),
    );
  }
}

class _RingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.25 * size.width / 600
      ..color = AppColors.primaryLight.withValues(alpha: 0.25);
    final center = size.center(Offset.zero);
    for (final r in [80, 140, 200, 260, 320]) {
      canvas.drawCircle(center, r * size.width / 600, paint);
    }
  }

  @override
  bool shouldRepaint(_RingsPainter oldDelegate) => false;
}
