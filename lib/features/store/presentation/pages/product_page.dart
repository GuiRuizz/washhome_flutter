import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';
import '../widgets/store_widgets.dart';

class ProductPage extends ConsumerStatefulWidget {
  const ProductPage({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends ConsumerState<ProductPage> {
  int _photo = 0;
  int _qty = 1;
  bool _adding = false;

  Future<void> _add(Product product, int inCart, {required bool goToCart}) async {
    setState(() => _adding = true);
    try {
      await ref.read(cartProvider.notifier).setItem(product.id, inCart + _qty);
      if (!mounted) return;
      if (goToCart) {
        context.push('/store/cart');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('$_qty ${_qty == 1 ? 'unidade adicionada' : 'unidades adicionadas'} ao carrinho'),
        ));
      }
      setState(() => _qty = 1);
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _adding = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = ref.watch(storeProductProvider(widget.slug));
    return Scaffold(
      appBar: WHAppBar(title: data.value?.product.name ?? 'Produto', actions: const [CartButton()]),
      body: switch (data) {
        AsyncData(:final value) => _content(context, value.product, value.related),
        AsyncError(:final error) => WHErrorState(
            message: '$error',
            onRetry: () => ref.invalidate(storeProductProvider(widget.slug)),
          ),
        _ => const WHLoadingState(),
      },
    );
  }

  Widget _content(BuildContext context, Product product, List<Product> related) {
    final theme = Theme.of(context);
    final inCart = ref.watch(cartProvider).value?.quantityOf(product.id) ?? 0;
    final available = (product.stock - inCart).clamp(0, product.stock);
    final soldOut = product.stock <= 0;
    final qty = _qty.clamp(1, available < 1 ? 1 : available);

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        SizedBox(
          height: 260,
          child: StoreImage(path: product.images.elementAtOrNull(_photo), label: product.name),
        ),
        if (product.images.length > 1)
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < product.images.length; i++)
                ChoiceChip(
                  label: Text('Foto ${i + 1}'),
                  selected: i == _photo,
                  onSelected: (_) => setState(() => _photo = i),
                ),
            ],
          ),
        const SizedBox(height: 16),
        if (product.sponsored)
          Text('Patrocinado', style: theme.textTheme.labelSmall?.copyWith(color: AppColors.warning)),
        Text(product.name, style: theme.textTheme.titleLarge),
        Text(
          [if (product.brand.isNotEmpty) product.brand, 'Cód. ${product.sku}', ?product.sellerName].join(' · '),
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 12),
        StorePrice(product: product, large: true),
        Text(
          soldOut
              ? 'Sem estoque no momento'
              : product.stock <= 5
                  ? 'Em estoque: últimas ${product.stock} unidades'
                  : 'Em estoque',
          style: theme.textTheme.bodySmall?.copyWith(color: soldOut ? AppColors.error : AppColors.success),
        ),
        const SizedBox(height: 16),
        if (!soldOut) ...[
          Row(
            children: [
              QuantityStepper(
                value: qty,
                max: available,
                enabled: available > 0 && !_adding,
                onChanged: (v) => setState(() => _qty = v),
              ),
              if (inCart > 0) Text('$inCart no carrinho', style: theme.textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 8),
          if (available == 0)
            Text('Você já tem todo o estoque no carrinho.', style: theme.textTheme.bodySmall)
          else ...[
            WHButton(label: 'Comprar agora', loading: _adding, onPressed: () => _add(product, inCart, goToCart: true)),
            const SizedBox(height: 8),
            WHButton(
              label: 'Adicionar ao carrinho',
              style: WHButtonStyle.secondary,
              onPressed: _adding ? null : () => _add(product, inCart, goToCart: false),
            ),
          ],
        ],
        const SizedBox(height: 24),
        if (product.description.isNotEmpty) ...[
          Text('Descrição', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(product.description, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 20),
        ],
        if (product.specs.isNotEmpty) ...[
          Text('Especificações', style: theme.textTheme.titleMedium),
          for (final s in product.specs)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(s.label, style: theme.textTheme.bodySmall),
              trailing: Text(s.value, style: theme.textTheme.bodyMedium),
            ),
          const SizedBox(height: 20),
        ],
        if (related.isNotEmpty) ...[
          Text('Você também pode gostar', style: theme.textTheme.titleMedium),
          for (final r in related)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: SizedBox(width: 48, height: 48, child: StoreImage(path: r.images.firstOrNull)),
              title: Text(r.name, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: Text(money(r.priceCents)),
              onTap: () => context.push('/store/products/${r.slug}'),
            ),
        ],
      ],
    );
  }
}
