import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/theme/app_colors.dart';

/// Vertical timeline shared by tracking and order detail pages.
class OrderStatusTimeline extends StatelessWidget {
  const OrderStatusTimeline({
    super.key,
    required this.status,
    this.kind = 'scheduled',
    this.compact = false,
  });

  final OrderStatus status;
  /// The order's kind: detail orders have their own steps.
  final String kind;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (status == OrderStatus.cancelled || status == OrderStatus.expired) {
      return _buildRow(
        context: context,
        label: status == OrderStatus.expired ? 'Ninguém aceitou a tempo' : 'Pedido cancelado',
        done: true,
        current: true,
        color: AppColors.error,
        isLast: true,
      );
    }

    final steps = OrderStatus.progressionFor(kind);
    final currentIndex = status.progressIndexIn(kind);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < steps.length; i++)
          _buildRow(
            context: context,
            label: steps[i].label,
            done: i < currentIndex,
            current: i == currentIndex,
            color: i <= currentIndex ? AppColors.primary : Theme.of(context).dividerColor,
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }

  Widget _buildRow({
    required BuildContext context,
    required String label,
    required bool done,
    required bool current,
    required Color color,
    required bool isLast,
  }) {
    final lineHeight = compact ? 28.0 : 42.0;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: current ? 16 : 12,
                  height: current ? 16 : 12,
                  decoration: BoxDecoration(
                    color: done || current ? color : Theme.of(context).scaffoldBackgroundColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: current ? 3 : 1.5),
                  ),
                  child: done && !current
                      ? Icon(PhosphorIcons.check, size: 9, color: AppColors.white)
                      : null,
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: done ? AppColors.primary : Theme.of(context).dividerColor,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : lineHeight * 0.45),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: current || done
                              ? Theme.of(context).textTheme.titleMedium?.color
                              : Theme.of(context).textTheme.bodySmall?.color,
                          fontWeight: current ? FontWeight.w700 : FontWeight.w500,
                        ),
                  ),
                  if (current && !compact) ...[
                    const SizedBox(height: 2),
                    Text(
                      'Status atual',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: color,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
