import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../orders_stream.dart';
import '../../../detail/detail_widgets.dart';
import '../../../payments/presentation/widgets/payment_card.dart';
import '../widgets/completion_code_card.dart';
import '../widgets/order_status_timeline.dart';
import '../widgets/response_deadline.dart';
import '../widgets/service_photos_card.dart';
import '../widgets/rating_bottom_sheet.dart';
import '../../../../core/features/feature_flags.dart';

class OrderDetailPage extends ConsumerWidget {
  const OrderDetailPage({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderAsync = ref.watch(liveOrderProvider(orderId));
    final reviewAsync = ref.watch(reviewProvider(orderId));

    return Scaffold(
      appBar: WHAppBar(title: 'Detalhes do pedido'),
      body: orderAsync.when(
        loading: () => const WHLoadingState(),
        error: (error, _) => WHErrorState(
          message: error.toString(),
          onRetry: () => ref.invalidate(liveOrderProvider(orderId)),
        ),
        data: (order) {
          if (order == null) {
            return const WHEmptyState(message: 'Pedido não encontrado');
          }
          final review = reviewAsync.value;
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(20, 20, 20, 32 + MediaQuery.paddingOf(context).bottom),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                WHCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Pedido ${order.id}',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          WHStatusBadge(
                            label: order.status.label,
                            color: order.status.color,
                            compact: true,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        order.title,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order.isOnDemand
                            ? 'Agora · pedido em ${Formatters.dateTime(order.createdAt)}'
                            : Formatters.dateTime(order.scheduledAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      ResponseDeadline(order: order),
                      if (order.cancellationReason != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          order.cancellationReason!,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.error),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                DetailCustomerCard(order: order),
                CompletionCodeCard(order: order),
                PaymentCard(order: order),
                const SizedBox(height: 16),
                ServicePhotosCard(order: order),
                const SizedBox(height: 16),
                if (order.status.isActive && ref.watch(featureOnProvider(Feature.tracking))) ...[
                  WHButton(
                    label: 'Acompanhar pedido',
                    icon: const Icon(Icons.map, color: AppColors.white, size: 18),
                    onPressed: () => context.push('/tracking/${order.id}'),
                  ),
                  const SizedBox(height: 12),
                ],
                if (order.status == OrderStatus.completed &&
                    (review != null || ref.watch(featureOnProvider(Feature.reviews)))) ...[
                  if (review == null)
                    WHButton(
                      label: 'Avaliar atendimento',
                      style: WHButtonStyle.secondary,
                      icon: Icon(Icons.star_border, color: AppColors.primaryOn(context), size: 18),
                      onPressed: () => showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                        builder: (_) => RatingBottomSheet(orderId: order.id),
                      ),
                    )
                  else
                    WHCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sua avaliação',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '★ ${review.rating}/5  ${review.tags.join(' · ')}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          if (review.comment != null) ...[
                            const SizedBox(height: 8),
                            Text(review.comment!, style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ],
                      ),
                    ),
                  const SizedBox(height: 12),
                ],
                if (ref.watch(featureOnProvider(Feature.booking)))
                  WHButton(
                    label: 'Repetir pedido',
                    style: WHButtonStyle.secondary,
                    icon: Icon(Icons.repeat, color: AppColors.primaryOn(context), size: 18),
                    onPressed: () => context.push('/booking', extra: order),
                  ),
                const SizedBox(height: 20),
                WHCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Recibo', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 16),
                      for (final item in order.items)
                        _receiptRow(
                          context,
                          '${item.vehicle.displayName} · ${item.vehicle.plate}\n${item.serviceLabel}',
                          Formatters.currency(item.price, order.currency),
                        ),
                      if (order.discount > 0)
                        _receiptRow(
                          context,
                          'Desconto${order.couponCode != null ? ' (${order.couponCode})' : ''}',
                          '- ${Formatters.currency(order.discount, order.currency)}',
                          highlight: AppColors.success,
                        ),
                      const SizedBox(height: 12),
                      _receiptRow(
                        context,
                        'Forma de pagamento',
                        order.paymentMethod.label,
                      ),
                      const Divider(height: 24),
                      _receiptRow(
                        context,
                        'Total',
                        Formatters.currency(order.total, order.currency),
                        bold: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                WHCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Local do atendimento', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 10),
                      Text(order.address.fullAddress, style: Theme.of(context).textTheme.bodyMedium),
                      if (order.address.notes != null) ...[
                        const SizedBox(height: 8),
                        Text('Obs.: ${order.address.notes}', style: Theme.of(context).textTheme.bodySmall),
                      ],
                      const SizedBox(height: 8),
                      Text(
                        order.address.hasWaterAndPower
                            ? 'Com água e energia disponíveis'
                            : 'Sem água/energia informada',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: order.address.hasWaterAndPower
                                  ? AppColors.success
                                  : AppColors.warning,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                WHCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Linha do tempo', style: Theme.of(context).textTheme.titleMedium),
                      const SizedBox(height: 20),
                      OrderStatusTimeline(status: order.status, kind: order.kind, compact: true),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _receiptRow(
    BuildContext context,
    String label,
    String value, {
    bool bold = false,
    Color? highlight,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodySmall)),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: highlight,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
