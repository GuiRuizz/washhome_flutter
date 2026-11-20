import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';

class WHStepper extends StatelessWidget {
  const WHStepper({
    super.key,
    required this.current,
    required this.total,
    this.labels,
  });

  /// Zero-based current step.
  final int current;
  final int total;
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    final progress = total <= 1 ? 1.0 : (current + 1) / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Etapa ${current + 1} de $total',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            Text(
              '${(progress * 100).round()}%',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: SizedBox(
            height: 6,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Container(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.borderDark
                        : AppColors.borderLight,
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: progress,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: AppGradients.metalHorizontal,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (labels != null) ...[
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(total, (i) {
              final active = i <= current;
              return Expanded(
                child: Text(
                  labels![i],
                  textAlign: i == 0
                      ? TextAlign.start
                      : i == total - 1
                          ? TextAlign.end
                          : TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: active ? AppColors.primary : null,
                        fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                      ),
                ),
              );
            }),
          ),
        ],
      ],
    );
  }
}
