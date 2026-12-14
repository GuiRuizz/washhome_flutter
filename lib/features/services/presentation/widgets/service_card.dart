import 'package:flutter/material.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/wash_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';

class WHServiceCard extends StatelessWidget {
  const WHServiceCard({
    super.key,
    required this.service,
    required this.price,
    this.onTap,
    this.compact = false,
  });

  final WashService service;
  final double price;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'service-${service.id}',
      child: WHCard(
        onTap: onTap,
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: compact ? 210 : double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(PhosphorIcons.sparkle, color: AppColors.primaryOn(context), size: 20),
                  ),
                  const Spacer(),
                  Text(
                    Formatters.currency(price),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.primaryOn(context),
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(service.name, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                service.description,
                maxLines: compact ? 2 : 3,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(PhosphorIcons.clock, size: 14, color: AppColors.primaryLight),
                  const SizedBox(width: 6),
                  Text(
                    '${service.durationMin} min',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
