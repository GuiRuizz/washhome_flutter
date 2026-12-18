import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../domain/store_models.dart';
import '../store_providers.dart';

class StoreOrdersPage extends ConsumerWidget {
  const StoreOrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: WHAppBar(title: 'Minhas compras'),
      body: switch (ref.watch(storeOrdersProvider)) {
        AsyncData(:final value) when value.isEmpty => WHEmptyState(
            icon: Icons.receipt_long_outlined,
            message: 'Você ainda não comprou na loja.',
            actionLabel: 'Ver produtos',
            onAction: () => context.go('/store'),
          ),
        AsyncData(:final value) => RefreshIndicator(
            onRefresh: () async => ref.invalidate(storeOrdersProvider),
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
              children: [
                for (final o in value)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    onTap: () => context.push('/store/orders/${o.id}'),
                    title: Text('Compra ${o.id}'),
                    subtitle: Text(
                      '${Formatters.dateTime(o.createdAt)} · ${o.itemCount} ${o.itemCount == 1 ? 'item' : 'itens'}\n'
                      '${storeOrderStatusLabel[o.status] ?? o.status}',
                    ),
                    isThreeLine: true,
                    trailing: Text(money(o.totalCents), style: Theme.of(context).textTheme.titleMedium),
                  ),
              ],
            ),
          ),
        AsyncError(:final error) => WHErrorState(message: '$error', onRetry: () => ref.invalidate(storeOrdersProvider)),
        _ => const WHLoadingState(),
      },
    );
  }
}
