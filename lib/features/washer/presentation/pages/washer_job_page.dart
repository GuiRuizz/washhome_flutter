import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../orders/presentation/orders_stream.dart';
import '../../../orders/presentation/widgets/order_status_timeline.dart';
import '../../../orders/presentation/widgets/response_deadline.dart';
import '../../../orders/presentation/widgets/service_photos_card.dart';
import '../../../detail/detail_widgets.dart';
import '../washer_providers.dart';
import '../widgets/washer_completion_card.dart';

/// Label of the button that moves the order to its next status; washing →
/// completed needs the customer's code (WasherCompletionCard).
const _advanceLabel = {
  OrderStatus.accepted: 'Estou a caminho',
  OrderStatus.onTheWay: 'Cheguei',
  OrderStatus.arrived: 'Iniciar lavagem',
};

/// Detail orders: pick the car up, work on it at the shop, bring it back;
/// delivering → completed needs the customer's code.
const _detailAdvanceLabel = {
  OrderStatus.accepted: 'Estou indo buscar o carro',
  OrderStatus.pickingUp: 'O carro chegou na loja',
  OrderStatus.atShop: 'Saí para devolver o carro',
};

/// The Washer shares their position while on the road.
const _onTheRoad = {OrderStatus.accepted, OrderStatus.onTheWay, OrderStatus.pickingUp, OrderStatus.delivering};

class WasherJobPage extends ConsumerStatefulWidget {
  const WasherJobPage({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<WasherJobPage> createState() => _WasherJobPageState();
}

class _WasherJobPageState extends ConsumerState<WasherJobPage> {
  bool _advancing = false;
  StreamSubscription<Position>? _location;
  DateTime _lastSent = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    ref.listenManual(liveOrderProvider(widget.orderId), (_, next) {
      final status = next.value?.status;
      _shareLocation(_onTheRoad.contains(status));
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _location?.cancel();
    super.dispose();
  }

  /// While accepted / on the way, sends the position at most every 15 s so the
  /// customer sees the Washer approaching.
  Future<void> _shareLocation(bool enabled) async {
    if (!enabled) {
      await _location?.cancel();
      if (mounted) setState(() => _location = null);
      return;
    }
    if (_location != null) return;
    // Claim the slot before awaiting, so two status updates don't open two streams.
    _location = const Stream<Position>.empty().listen(null);
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) permission = await Geolocator.requestPermission();
    // Left the page (or the status moved on) while asking: don't start tracking.
    if (!mounted || _location == null) return;
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      setState(() => _location = null);
      return;
    }
    _location = Geolocator.getPositionStream().listen((pos) {
      if (DateTime.now().difference(_lastSent) < const Duration(seconds: 15)) return;
      _lastSent = DateTime.now();
      ref
          .read(washerRepositoryProvider)
          .sendLocation(widget.orderId, pos.latitude, pos.longitude)
          .catchError((_) {}); // the next position retries
    }, onError: (_) {});
    if (mounted) setState(() {});
  }

  Future<void> _advance(Order order) async {
    setState(() => _advancing = true);
    try {
      final updated = await ref.read(washerRepositoryProvider).advance(order.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Status: ${updated.status.label}')));
      }
      refreshWasher(ref, order.id);
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _advancing = false);
    }
  }

  /// Opens the route in Google Maps / Waze (or their website when the app is not installed).
  Future<void> _openRoute(String url) async {
    final opened = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication).catchError((_) => false);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Não foi possível abrir a rota')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderAsync = ref.watch(liveOrderProvider(widget.orderId));

    return Scaffold(
      appBar: WHAppBar(title: 'Serviço'),
      body: switch (orderAsync) {
        AsyncData(:final value?) => _content(context, value),
        AsyncData() => const WHEmptyState(message: 'Serviço não encontrado'),
        AsyncError(:final error) =>
          WHErrorState(message: '$error', onRetry: () => ref.invalidate(liveOrderProvider(widget.orderId))),
        _ => const WHLoadingState(),
      },
    );
  }

  Widget _content(BuildContext context, Order order) {
    final theme = Theme.of(context);
    final label = (order.isDetail ? _detailAdvanceLabel : _advanceLabel)[order.status];
    final address = order.address;
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
      children: [
        WHCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: Text('Serviço ${order.id}', style: theme.textTheme.titleMedium)),
                  WHStatusBadge(label: order.status.label, color: order.status.color, compact: true),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                order.isOnDemand ? 'Agora (lavagem imediata)' : Formatters.dateTime(order.scheduledAt),
                style: theme.textTheme.bodySmall,
              ),
              ResponseDeadline(order: order, washer: true),
              const SizedBox(height: 12),
              for (final item in order.items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    '${item.vehicle.displayName} · ${item.vehicle.color} · ${item.vehicle.plate}\n${item.serviceLabel}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              const SizedBox(height: 6),
              Text(
                order.status == OrderStatus.quoteRequested
                    ? 'Defina o valor no orçamento'
                    : 'Você recebe ${Formatters.currency(order.earnings, order.currency)}',
                style: theme.textTheme.bodySmall,
              ),
              if (order.isDetail && (order.detailServices.isNotEmpty || order.notes != null)) ...[
                const SizedBox(height: 6),
                Text(
                  'O cliente pediu: ${order.detailServices.join(', ')}${order.notes == null ? '' : '\n“${order.notes}”'}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
              if (order.quoteNotes != null) ...[
                const SizedBox(height: 6),
                Text(
                  'Orçamento: ${order.quoteNotes}${order.quoteDays != null ? ' · devolução em até ${order.quoteDays} dia(s)' : ''}',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        WHCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(address.label, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              SelectableText(address.fullAddress, style: theme.textTheme.bodyMedium),
              if (address.notes != null) Text('“${address.notes}”', style: theme.textTheme.bodySmall),
              if (address.hasWaterAndPower)
                Text(
                  'Água e energia no local',
                  style: theme.textTheme.labelSmall?.copyWith(color: AppColors.success),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (order.status == OrderStatus.onTheWay) ...[
          Row(
            children: [
              Expanded(
                child: WHButton(
                  label: 'Google Maps',
                  expanded: true,
                  style: WHButtonStyle.secondary,
                  icon: Icon(Icons.map, color: AppColors.primaryOn(context), size: 18),
                  onPressed: () => _openRoute(
                    'https://www.google.com/maps/dir/?api=1&destination=${address.lat},${address.lng}&travelmode=driving',
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: WHButton(
                  label: 'Waze',
                  style: WHButtonStyle.secondary,
                  icon: Icon(Icons.navigation, color: AppColors.primaryOn(context), size: 18),
                  onPressed: () => _openRoute('https://waze.com/ul?ll=${address.lat},${address.lng}&navigate=yes'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        if (order.returnRequestedAt != null && order.status == OrderStatus.delivering) ...[
          Text(
            'O cliente pediu o carro de volta. Devolva o carro e conclua com o código dele: você recebe normalmente.',
            style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.warning),
          ),
          const SizedBox(height: 16),
        ],
        if (order.status == OrderStatus.quoteRequested) ...[
          QuoteForm(order: order),
          const SizedBox(height: 16),
        ],
        if (order.status == OrderStatus.quoted) ...[
          WHCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Orçamento enviado', style: theme.textTheme.titleMedium),
                Text(
                  'Se o cliente aprovar e pagar, você recebe ${Formatters.currency(order.earnings)}.',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (order.status == order.finalStage) ...[
          WasherCompletionCard(order: order),
          const SizedBox(height: 16),
        ],
        ServicePhotosCard(order: order, washer: true),
        const SizedBox(height: 16),
        if (label != null) ...[
          WHButton(
            label: label,
            icon: const Icon(Icons.arrow_forward, color: AppColors.white, size: 18),
            loading: _advancing,
            onPressed: () => _advance(order),
          ),
          if (_location != null) ...[
            const SizedBox(height: 8),
            Text(
              'Compartilhando sua localização com o cliente',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(color: AppColors.success),
            ),
          ],
          const SizedBox(height: 16),
        ],
        WHCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Linha do tempo', style: theme.textTheme.titleMedium),
              const SizedBox(height: 20),
              OrderStatusTimeline(status: order.status, kind: order.kind, compact: true),
            ],
          ),
        ),
      ],
    );
  }
}
