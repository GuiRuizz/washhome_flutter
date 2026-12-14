import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../orders/presentation/widgets/completion_code_card.dart';
import '../../../payments/presentation/widgets/payment_card.dart';
import '../../../orders/presentation/orders_stream.dart';
import '../../../orders/presentation/widgets/order_status_timeline.dart';
import '../../../orders/presentation/widgets/response_deadline.dart';
import '../../../orders/presentation/widgets/service_photos_card.dart';
import '../tracking_providers.dart';

class TrackingPage extends ConsumerStatefulWidget {
  const TrackingPage({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<TrackingPage> createState() => _TrackingPageState();
}

class _TrackingPageState extends ConsumerState<TrackingPage> {
  bool _cancelling = false;

  Future<void> _cancelOrder() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancelar pedido?'),
        content: const Text(
          'O lavador será avisado e o pedido será marcado como cancelado.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Manter pedido'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Cancelar pedido'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _cancelling = true);
    try {
      await ref.read(trackingRepositoryProvider).cancelOrder(widget.orderId);
      ref.invalidate(ordersStreamProvider);
      ref.invalidate(liveOrderProvider(widget.orderId));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível cancelar o pedido.')),
      );
    } finally {
      if (mounted) setState(() => _cancelling = false);
    }
  }

  void _placeholder(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final orderAsync = ref.watch(liveOrderProvider(widget.orderId));
    final washerAsync = ref.watch(washerPositionProvider(widget.orderId));

    return Scaffold(
      appBar: WHAppBar(
        title: 'Acompanhar pedido',
        onBack: () => context.go('/home'),
      ),
      body: orderAsync.when(
        loading: () => const WHLoadingState(),
        error: (error, _) => WHErrorState(
          message: error.toString(),
          onRetry: () => ref.invalidate(liveOrderProvider(widget.orderId)),
        ),
        data: (order) {
          if (order == null) {
            return const WHEmptyState(message: 'Pedido não encontrado');
          }
          return _buildContent(context, order, washerAsync.value, washerAsync.isLoading);
        },
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    Order order,
    Washer? washer,
    bool washerLoading,
  ) {
    final progress = (order.status.progressIndex + 1) /
        (order.status.isFinished && order.status != OrderStatus.completed ? 1 : OrderStatus.progression.length);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(liveOrderProvider(widget.orderId));
        await ref.read(orderRepositoryProvider).getOrder(widget.orderId);
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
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
                      Text('Pedido ${order.id}', style: Theme.of(context).textTheme.titleMedium),
                      WHStatusBadge(
                        label: order.status.label,
                        color: order.status.color,
                        compact: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      minHeight: 8,
                      backgroundColor: Theme.of(context).dividerColor,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    order.isOnDemand
                        ? 'Lavagem imediata'
                        : 'Chegada prevista: ${Formatters.dateTime(order.scheduledAt)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  ResponseDeadline(order: order),
                ],
              ),
            ),
            const SizedBox(height: 16),
            CompletionCodeCard(order: order),
            PaymentCard(order: order),
            const SizedBox(height: 16),
            ServicePhotosCard(order: order),
            const SizedBox(height: 16),
            _buildMap(context, order, washer),
            const SizedBox(height: 16),
            if (washer != null || washerLoading) ...[
              _buildWasherCard(context, washer, washerLoading),
              const SizedBox(height: 16),
            ],
            WHCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Linha do tempo',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 20),
                  OrderStatusTimeline(status: order.status),
                ],
              ),
            ),
            if (order.status.isActive) ...[
              const SizedBox(height: 20),
              WHButton(
                label: 'Cancelar pedido',
                style: WHButtonStyle.destructive,
                loading: _cancelling,
                onPressed: _cancelling ? null : _cancelOrder,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildMap(BuildContext context, Order order, Washer? washer) {
    final address = LatLng(order.address.lat, order.address.lng);
    final markers = <Marker>[
      Marker(
        point: address,
        width: 44,
        height: 44,
        child: Icon(
          Icons.location_pin,
          size: 42,
          color: AppColors.primaryDark,
        ),
      ),
      if (washer != null)
        Marker(
          point: LatLng(washer.lat, washer.lng),
          width: 44,
          height: 44,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.white, width: 2),
            ),
            child: Icon(
              PhosphorIcons.car,
              size: 22,
              color: AppColors.white,
            ),
          ),
        ),
    ];

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 240,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: address,
            initialZoom: 15,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.washhome.app',
            ),
            MarkerLayer(markers: markers),
          ],
        ),
      ),
    );
  }

  Widget _buildWasherCard(BuildContext context, Washer? washer, bool loading) {
    return WHCard(
      child: loading || washer == null
          ? const SizedBox(
              height: 64,
              child: Center(child: CircularProgressIndicator()),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                      child: Text(
                        Formatters.initials(washer.name),
                        style: const TextStyle(
                          color: AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            washer.name,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            '★ ${washer.rating.toStringAsFixed(1)} · ${washer.tools}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: WHButton(
                        label: 'Ligar',
                        style: WHButtonStyle.secondary,
                        height: 46,
                        icon: const Icon(Icons.phone, size: 18, color: AppColors.primary),
                        onPressed: () => _placeholder('Ligação: ${washer.phone}'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: WHButton(
                        label: 'Chat',
                        style: WHButtonStyle.secondary,
                        height: 46,
                        icon: const Icon(Icons.chat_bubble_outline, size: 18, color: AppColors.primary),
                        onPressed: () => _placeholder('Chat disponível em breve'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}
