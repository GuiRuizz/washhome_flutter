import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart' as stripe;

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../payments/presentation/widgets/payment_card.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';
import '../widgets/store_widgets.dart';
import 'cart_page.dart';

class StoreOrderPage extends ConsumerStatefulWidget {
  const StoreOrderPage({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<StoreOrderPage> createState() => _StoreOrderPageState();
}

class _StoreOrderPageState extends ConsumerState<StoreOrderPage> {
  bool _cancelling = false;

  Future<void> _cancel() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancelar esta compra?'),
        content: const Text('Os produtos voltam para o estoque. Nada foi cobrado.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Voltar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Cancelar compra')),
        ],
      ),
    );
    if (ok != true) return;
    setState(() => _cancelling = true);
    try {
      await ref.read(storeRepositoryProvider).cancel(widget.orderId);
      ref
        ..invalidate(storeOrderProvider(widget.orderId))
        ..invalidate(storeOrdersProvider);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Compra cancelada')));
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _cancelling = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = ref.watch(storeOrderProvider(widget.orderId));
    return Scaffold(
      appBar: WHAppBar(title: 'Compra ${widget.orderId}'),
      body: switch (order) {
        AsyncData(:final value) => _content(context, value),
        AsyncError(:final error) =>
          WHErrorState(message: '$error', onRetry: () => ref.invalidate(storeOrderProvider(widget.orderId))),
        _ => const WHLoadingState(),
      },
    );
  }

  Widget _content(BuildContext context, StoreOrder o) {
    final theme = Theme.of(context);
    final a = o.shippingAddress;
    final showSteps = o.status != 'pending_payment' && o.status != 'cancelled';
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
      children: [
        Row(
          children: [
            WHStatusBadge(
              label: storeOrderStatusLabel[o.status] ?? o.status,
              color: switch (o.status) {
                'pending_payment' => AppColors.warning,
                'cancelled' => AppColors.error,
                'completed' => AppColors.success,
                _ => AppColors.primary,
              },
              compact: true,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                o.paidAt == null
                    ? 'Feita em ${Formatters.dateTime(o.createdAt)}'
                    : 'Pago com ${o.paymentMethod.label} em ${Formatters.dateTime(o.paidAt!)}',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (o.unpaid) ...[
          _StorePaymentCard(order: o),
          const SizedBox(height: 16),
        ],
        for (final so in o.sellerOrders) ...[
          WHCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.storefront_outlined, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(so.sellerName, style: theme.textTheme.titleMedium)),
                    if (showSteps) Text(fulfillmentLabel[so.status] ?? so.status, style: theme.textTheme.labelMedium),
                  ],
                ),
                if (showSteps && so.status != 'cancelled') ...[
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (final (i, s) in fulfillmentFlow.indexed)
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: Semantics(
                              label: '${fulfillmentLabel[s]}${i <= fulfillmentFlow.indexOf(so.status) ? ', feito' : ''}',
                              child: Container(
                                height: 6,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: i <= fulfillmentFlow.indexOf(so.status)
                                      ? AppColors.primary
                                      : theme.dividerColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
                if (so.trackingCode.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  SelectableText(
                    'Código de rastreio: ${so.trackingCode}'
                    '${so.shippedAt == null ? '' : ' · enviado em ${Formatters.date(so.shippedAt!)}'}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
                const SizedBox(height: 8),
                for (final it in so.items)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: SizedBox(width: 48, height: 48, child: StoreImage(path: it.image)),
                    title: Text(it.productName, maxLines: 2, overflow: TextOverflow.ellipsis),
                    subtitle: Text('Cód. ${it.sku} · ${it.quantity} × ${money(it.unitPriceCents)}'),
                    trailing: Text(money(it.totalCents)),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        WHCard(
          child: Column(
            children: [
              TotalRow(label: 'Subtotal', value: money(o.subtotalCents)),
              TotalRow(
                label: 'Frete',
                value: o.shippingCents == 0 ? 'Grátis' : money(o.shippingCents),
                valueColor: o.shippingCents == 0 ? AppColors.success : null,
              ),
              const Divider(),
              TotalRow(label: 'Total', value: money(o.totalCents), bold: true),
            ],
          ),
        ),
        const SizedBox(height: 16),
        WHCard(
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.location_on_outlined),
            title: Text('Entrega em ${(a['label'] as String?)?.isNotEmpty == true ? a['label'] : 'endereço cadastrado'}'),
            subtitle: Text(
              '${a['street']}, ${a['number']}${(a['complement'] as String?)?.isNotEmpty == true ? ', ${a['complement']}' : ''}'
              ' - ${a['district']}\n${a['city']}/${a['state']} · CEP ${a['zip']}',
            ),
          ),
        ),
        if (o.unpaid) ...[
          const SizedBox(height: 16),
          WHButton(label: 'Cancelar compra', style: WHButtonStyle.destructive, loading: _cancelling, onPressed: _cancel),
        ],
      ],
    );
  }
}

/// Pays a store order with Stripe's PaymentSheet, then waits for the API to
/// see the payment (GET /store/orders/:id).
class _StorePaymentCard extends ConsumerStatefulWidget {
  const _StorePaymentCard({required this.order});

  final StoreOrder order;

  @override
  ConsumerState<_StorePaymentCard> createState() => _StorePaymentCardState();
}

class _StorePaymentCardState extends ConsumerState<_StorePaymentCard> {
  late PaymentMethod _method = widget.order.paymentMethod;
  bool _busy = false;
  String? _error;

  Future<void> _pay() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final repo = ref.read(storeRepositoryProvider);
    final id = widget.order.id;
    try {
      final intent = await repo.pay(id, _method);
      if (intent.clientSecret.isEmpty) {
        _error = 'O pagamento online está indisponível no momento. Seu pedido fica reservado; volte para pagar depois.';
        return;
      }
      await presentPaymentSheet(clientSecret: intent.clientSecret, publishableKey: intent.publishableKey);
      for (var i = 0; i < 10; i++) {
        if (!(await repo.order(id)).unpaid) break;
        await Future<void>.delayed(const Duration(seconds: 3));
      }
      ref
        ..invalidate(storeOrderProvider(id))
        ..invalidate(storeOrdersProvider);
    } on stripe.StripeException catch (e) {
      if (e.error.code != stripe.FailureCode.Canceled) {
        _error = e.error.localizedMessage ?? 'Não foi possível concluir o pagamento.';
      }
    } on AppException catch (e) {
      _error = e.message;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = money(widget.order.totalCents);
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text('Pagamento', style: theme.textTheme.titleMedium)),
              Text(total, style: theme.textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 4),
          Text('Pague para o vendedor separar seus produtos.', style: theme.textTheme.bodySmall),
          const SizedBox(height: 14),
          if (!nativePaymentSheet)
            Text('Para pagar, abra a compra no app do celular ou no site.', style: theme.textTheme.bodySmall)
          else ...[
            Wrap(
              spacing: 8,
              children: [
                for (final m in ref.read(paymentRepositoryProvider).getMethods())
                  WHChip(label: m.label, selected: m == _method, enabled: !_busy, onSelected: () => setState(() => _method = m)),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
            ],
            const SizedBox(height: 14),
            WHButton(
              label: _method == PaymentMethod.pix ? 'Gerar Pix de $total' : 'Pagar $total',
              icon: const Icon(Icons.lock, color: AppColors.white, size: 18),
              loading: _busy,
              onPressed: _pay,
            ),
          ],
        ],
      ),
    );
  }
}
