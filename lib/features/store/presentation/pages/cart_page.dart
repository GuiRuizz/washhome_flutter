import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';
import '../widgets/store_widgets.dart';

class CartPage extends ConsumerStatefulWidget {
  const CartPage({super.key});

  @override
  ConsumerState<CartPage> createState() => _CartPageState();
}

class _CartPageState extends ConsumerState<CartPage> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _clear() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Esvaziar o carrinho?'),
        content: const Text('Todos os produtos serão removidos.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Voltar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Esvaziar')),
        ],
      ),
    );
    if (ok == true) await _run(() => ref.read(cartProvider.notifier).clear());
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final hasItems = cart.value?.items.isNotEmpty ?? false;
    return Scaffold(
      appBar: WHAppBar(
        title: 'Carrinho',
        actions: [if (hasItems) TextButton(onPressed: _busy ? null : _clear, child: const Text('Esvaziar'))],
      ),
      body: switch (cart) {
        AsyncData(:final value) when value.items.isEmpty => WHEmptyState(
            icon: Icons.shopping_cart_outlined,
            message: 'Seu carrinho está vazio. Encontre produtos de limpeza, equipamentos e EPIs na loja.',
            actionLabel: 'Ver produtos',
            onAction: () => context.go('/store'),
          ),
        AsyncData(:final value) => _content(context, value),
        AsyncError(:final error) => WHErrorState(message: '$error', onRetry: () => ref.invalidate(cartProvider)),
        _ => const WHLoadingState(),
      },
    );
  }

  Widget _content(BuildContext context, Cart cart) {
    final theme = Theme.of(context);
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
      children: [
        for (final line in cart.items)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: WHCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () => context.push('/store/products/${line.product.slug}'),
                    child: SizedBox(width: 72, height: 72, child: StoreImage(path: line.product.images.firstOrNull)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(line.product.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                        Text(
                          '${money(line.product.priceCents)} cada'
                          '${line.product.sellerName == null ? '' : ' · ${line.product.sellerName}'}',
                          style: theme.textTheme.bodySmall,
                        ),
                        if (line.problem != null)
                          Text(line.problem!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
                        Row(
                          children: [
                            QuantityStepper(
                              value: line.quantity,
                              max: line.quantity > line.product.stock ? line.quantity : line.product.stock,
                              enabled: !_busy,
                              onChanged: (q) => _run(() => ref.read(cartProvider.notifier).setItem(line.product.id, q)),
                            ),
                            const Spacer(),
                            IconButton(
                              tooltip: 'Remover ${line.product.name}',
                              icon: const Icon(Icons.delete_outline),
                              onPressed: _busy
                                  ? null
                                  : () => _run(() => ref.read(cartProvider.notifier).setItem(line.product.id, 0)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text(money(line.totalCents), style: theme.textTheme.titleMedium),
                ],
              ),
            ),
          ),
        const SizedBox(height: 8),
        TotalRow(
          label: 'Subtotal (${cart.itemCount} ${cart.itemCount == 1 ? 'item' : 'itens'})',
          value: money(cart.subtotalCents),
        ),
        const TotalRow(label: 'Frete', value: 'Grátis', valueColor: AppColors.success),
        const Divider(),
        TotalRow(label: 'Total', value: money(cart.subtotalCents), bold: true),
        const SizedBox(height: 16),
        if (cart.canCheckout)
          WHButton(label: 'Continuar para o pagamento', onPressed: () => context.push('/store/checkout'))
        else
          Text(
            'Ajuste os itens indicados para continuar.',
            style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.warning),
          ),
      ],
    );
  }
}

class TotalRow extends StatelessWidget {
  const TotalRow({super.key, required this.label, required this.value, this.bold = false, this.valueColor});

  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final style = bold ? Theme.of(context).textTheme.titleMedium : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style?.copyWith(color: valueColor))],
      ),
    );
  }
}
