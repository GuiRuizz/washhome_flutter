import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../addresses/presentation/addresses_controller.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';
import 'cart_page.dart';

class CheckoutPage extends ConsumerStatefulWidget {
  const CheckoutPage({super.key});

  @override
  ConsumerState<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends ConsumerState<CheckoutPage> {
  String? _addressId;
  PaymentMethod _method = PaymentMethod.creditCard;
  bool _sending = false;
  String? _error;
  // One key per checkout: a retried request creates one order.
  final _idempotencyKey = ApiClient.idempotencyKey();

  Future<void> _submit(String addressId) async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final out = await ref
          .read(storeRepositoryProvider)
          .checkout(addressId: addressId, method: _method, idempotencyKey: _idempotencyKey);
      ref
        ..invalidate(cartProvider)
        ..invalidate(storeOrdersProvider);
      if (mounted) context.pushReplacement('/store/orders/${out.order.id}');
    } on AppException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final addresses = ref.watch(addressesControllerProvider);
    return Scaffold(
      appBar: WHAppBar(title: 'Finalizar compra'),
      body: switch ((cart, addresses)) {
        (AsyncData(value: final c), AsyncData(value: final list)) =>
          // The store only ships within Brazil.
          _content(context, c, list.where((a) => a.country == baseCountry).toList()),
        (AsyncError(:final error), _) || (_, AsyncError(:final error)) => WHErrorState(
            message: '$error',
            onRetry: () => ref
              ..invalidate(cartProvider)
              ..invalidate(addressesControllerProvider),
          ),
        _ => const WHLoadingState(),
      },
    );
  }

  Widget _content(BuildContext context, Cart cart, List<Address> list) {
    final theme = Theme.of(context);
    if (cart.items.isEmpty) {
      return WHEmptyState(message: 'Seu carrinho está vazio.', actionLabel: 'Ver produtos', onAction: () => context.go('/store'));
    }
    final chosen = _addressId ?? list.firstOrNull?.id;
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
      children: [
        Text('Endereço de entrega', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        if (list.isEmpty)
          Text('Cadastre um endereço no Brasil para receber seus produtos.', style: theme.textTheme.bodySmall),
        RadioGroup<String>(
          groupValue: chosen,
          onChanged: (id) => setState(() => _addressId = id),
          child: Column(
            children: [
              for (final a in list)
                RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  value: a.id,
                  title: Text(a.label),
                  subtitle: Text('${a.shortAddress} · ${a.city}/${a.state} · CEP ${a.zip}'),
                ),
            ],
          ),
        ),
        TextButton.icon(
          onPressed: () => context.push('/addresses/new?returnTo=/store/checkout'),
          icon: const Icon(Icons.add),
          label: const Text('Novo endereço'),
        ),
        const SizedBox(height: 16),
        Text('Pagamento', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final m in ref.read(paymentRepositoryProvider).getMethods())
              WHChip(label: m.label, selected: m == _method, onSelected: () => setState(() => _method = m)),
          ],
        ),
        const SizedBox(height: 6),
        Text('Você paga na próxima etapa, com segurança pelo Stripe.', style: theme.textTheme.bodySmall),
        const SizedBox(height: 20),
        WHCard(
          child: Column(
            children: [
              for (final l in cart.items)
                TotalRow(label: '${l.quantity}× ${l.product.name}', value: money(l.totalCents)),
              const TotalRow(label: 'Frete', value: 'Grátis', valueColor: AppColors.success),
              const Divider(),
              TotalRow(label: 'Total', value: money(cart.subtotalCents), bold: true),
            ],
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
        ],
        if (!cart.canCheckout) ...[
          const SizedBox(height: 12),
          Text(
            'Há itens sem estoque suficiente. Revise o carrinho.',
            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.warning),
          ),
        ],
        const SizedBox(height: 16),
        WHButton(
          label: 'Fazer pedido',
          loading: _sending,
          onPressed: chosen != null && cart.canCheckout ? () => _submit(chosen) : null,
        ),
      ],
    );
  }
}
