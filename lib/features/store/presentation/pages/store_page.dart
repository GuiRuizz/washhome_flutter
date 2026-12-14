import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';
import '../widgets/store_widgets.dart';

/// Catalog: search, category, brand, stock and sort.
class StorePage extends ConsumerStatefulWidget {
  const StorePage({super.key});

  @override
  ConsumerState<StorePage> createState() => _StorePageState();
}

class _StorePageState extends ConsumerState<StorePage> {
  ProductFilters _f = noFilters;
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _set(ProductFilters f) => setState(() => _f = f);

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(storeCategoriesProvider).value ?? const [];
    final root = categories.where((c) => c.slug == _f.category || c.children.any((s) => s.slug == _f.category)).firstOrNull;
    final brands = ref.watch(storeBrandsProvider(_f)).value ?? const [];
    final products = ref.watch(storeProductsProvider(_f));

    return Scaffold(
      appBar: WHAppBar(
        title: 'Loja',
        actions: [
          IconButton(
            tooltip: 'Minhas compras',
            icon: const Icon(Icons.receipt_long_outlined),
            onPressed: () => context.push('/store/orders'),
          ),
          const CartButton(),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          TextField(
            controller: _search,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Buscar produtos, marcas…',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _f.q.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Limpar busca',
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        _search.clear();
                        _set((q: '', category: _f.category, brand: _f.brand, inStock: _f.inStock, sort: _f.sort));
                      },
                    ),
            ),
            onSubmitted: (q) => _set((q: q, category: _f.category, brand: _f.brand, inStock: _f.inStock, sort: _f.sort)),
          ),
          const SizedBox(height: 12),
          _Chips(children: [
            WHChip(label: 'Tudo', selected: _f.category.isEmpty, onSelected: () => _category('')),
            for (final c in categories) WHChip(label: c.name, selected: c == root, onSelected: () => _category(c.slug)),
          ]),
          if (root != null && root.children.isNotEmpty) ...[
            const SizedBox(height: 8),
            _Chips(children: [
              for (final s in root.children)
                WHChip(
                  label: s.name,
                  selected: s.slug == _f.category,
                  onSelected: () => _category(s.slug == _f.category ? root.slug : s.slug),
                ),
            ]),
          ],
          if (brands.length > 1) ...[
            const SizedBox(height: 8),
            _Chips(children: [
              for (final b in brands)
                WHChip(
                  label: b,
                  selected: b == _f.brand,
                  onSelected: () => _set((
                    q: _f.q,
                    category: _f.category,
                    brand: b == _f.brand ? '' : b,
                    inStock: _f.inStock,
                    sort: _f.sort,
                  )),
                ),
            ]),
          ],
          Row(
            children: [
              Expanded(
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text('Só com estoque'),
                  value: _f.inStock,
                  onChanged: (v) => _set((q: _f.q, category: _f.category, brand: _f.brand, inStock: v!, sort: _f.sort)),
                ),
              ),
              DropdownButton<String>(
                value: _f.sort,
                underline: const SizedBox.shrink(),
                items: [for (final e in storeSorts.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
                onChanged: (s) => _set((q: _f.q, category: _f.category, brand: _f.brand, inStock: _f.inStock, sort: s!)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          switch (products) {
            AsyncData(:final value) when value.isEmpty =>
              const WHEmptyState(message: 'Nenhum produto encontrado. Tente outra busca ou categoria.'),
            AsyncData(:final value) => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: value.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 240,
                  mainAxisExtent: 290,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, i) => _ProductTile(product: value[i]),
              ),
            AsyncError(:final error) =>
              WHErrorState(message: '$error', onRetry: () => ref.invalidate(storeProductsProvider(_f))),
            _ => const WHLoadingState(),
          },
        ],
      ),
    );
  }

  void _category(String slug) => _set((q: _f.q, category: slug, brand: '', inStock: _f.inStock, sort: _f.sort));
}

class _Chips extends StatelessWidget {
  const _Chips({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final c in children) Padding(padding: const EdgeInsets.only(right: 8), child: c),
        ],
      ),
    );
  }
}

class _ProductTile extends StatelessWidget {
  const _ProductTile({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WHCard(
      padding: EdgeInsets.zero,
      onTap: () => context.push('/store/products/${product.slug}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 140,
            child: StoreImage(path: product.images.firstOrNull),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (product.sponsored)
                    Text('Patrocinado', style: theme.textTheme.labelSmall?.copyWith(color: AppColors.warning)),
                  Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.bodyMedium),
                  if (product.brand.isNotEmpty) Text(product.brand, style: theme.textTheme.bodySmall),
                  const Spacer(),
                  StorePrice(product: product),
                  if (product.stock <= 0)
                    Text('Sem estoque', style: theme.textTheme.labelSmall?.copyWith(color: AppColors.error)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
