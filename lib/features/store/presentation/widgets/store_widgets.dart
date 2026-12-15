import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';

/// A product photo from the API (public), or a box icon without photos.
class StoreImage extends ConsumerWidget {
  const StoreImage({super.key, required this.path, this.size, this.label = ''});

  final String? path;
  final double? size;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placeholder = Container(
      width: size,
      height: size,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(Icons.inventory_2_outlined, color: Theme.of(context).hintColor),
    );
    if (path == null) return placeholder;
    return Image.network(
      ref.read(apiClientProvider).mediaUrl(path!),
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: label,
      errorBuilder: (_, _, _) => placeholder,
    );
  }
}

/// Price, the old price struck through and the discount.
class StorePrice extends StatelessWidget {
  const StorePrice({super.key, required this.product, this.large = false});

  final Product product;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final off = product.discountPercent;
    return FittedBox(
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 6,
        children: [
          Text(money(product.priceCents), style: large ? theme.textTheme.headlineSmall : theme.textTheme.titleMedium),
          if (off > 0) ...[
            Text(
              money(product.compareAtPriceCents),
              style: theme.textTheme.bodySmall?.copyWith(decoration: TextDecoration.lineThrough),
            ),
            Text('-$off%', style: theme.textTheme.labelMedium?.copyWith(color: AppColors.success)),
          ],
        ],
      ),
    );
  }
}

/// App bar action to the cart, with the item count.
class CartButton extends ConsumerWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartProvider).value?.itemCount ?? 0;
    return IconButton(
      tooltip: count == 0 ? 'Carrinho' : 'Carrinho, $count ${count == 1 ? 'item' : 'itens'}',
      onPressed: () => context.push('/store/cart'),
      icon: Badge(isLabelVisible: count > 0, label: Text('$count'), child: const Icon(Icons.shopping_cart_outlined)),
    );
  }
}

/// − n + ; [max] caps the quantity (stock).
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({super.key, required this.value, required this.max, required this.onChanged, this.enabled = true});

  final int value;
  final int max;
  final ValueChanged<int> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Diminuir',
          onPressed: enabled && value > 1 ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove),
        ),
        Semantics(label: 'Quantidade', value: '$value', child: Text('$value', style: Theme.of(context).textTheme.titleMedium)),
        IconButton(
          tooltip: 'Aumentar',
          onPressed: enabled && value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}

/// Yellow "Patrocinado" pill, as on the web.
class SponsoredBadge extends StatelessWidget {
  const SponsoredBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: AppColors.signal, borderRadius: BorderRadius.circular(999)),
      child: Text(
        'Patrocinado',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.ink, fontWeight: FontWeight.w700, fontSize: 11),
      ),
    );
  }
}
