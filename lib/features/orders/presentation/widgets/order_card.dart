import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_status_badge.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order, this.onTap});

  final Order order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return WHCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  order.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              WHStatusBadge(
                label: order.status.label,
                color: order.status.color,
                compact: true,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Icon(PhosphorIcons.car, size: 16, color: AppColors.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  order.vehiclesLabel,
                  style: Theme.of(context).textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                PhosphorIcons.calendarBlank,
                size: 16,
                color: AppColors.primaryOn(context),
              ),
              const SizedBox(width: 6),
              Text(
                order.isOnDemand ? 'Agora · ${Formatters.dateTime(order.createdAt)}' : Formatters.dateTime(order.scheduledAt),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                PhosphorIcons.mapPin,
                size: 16,
                color: AppColors.primaryOn(context),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  order.address.shortAddress,
                  style: Theme.of(context).textTheme.bodySmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.id,
                style: Theme.of(context).textTheme.labelSmall,
              ),
              Text(
                Formatters.currency(order.total, order.currency),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
