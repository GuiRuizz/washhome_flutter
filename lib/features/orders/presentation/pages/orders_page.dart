import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../orders_stream.dart';
import '../widgets/order_card.dart';

class OrdersPage extends ConsumerWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(ordersStreamProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: WHAppBar(
          title: 'Meus pedidos',
          showBack: false,
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Ativos'),
              Tab(text: 'Concluídos'),
              Tab(text: 'Cancelados'),
            ],
          ),
        ),
        body: ordersAsync.when(
          loading: () => const WHLoadingState(),
          error: (error, _) => WHErrorState(
            message: error.toString(),
            onRetry: () => ref.invalidate(ordersStreamProvider),
          ),
          data: (orders) => TabBarView(
            children: [
              _OrderList(
                orders: _filter(orders, active: true),
                emptyMessage: 'Você não tem pedidos em andamento.',
              ),
              _OrderList(
                orders: _filter(orders, status: OrderStatus.completed),
                emptyMessage: 'Nenhum pedido concluído ainda.',
              ),
              _OrderList(
                orders: _filter(orders, status: OrderStatus.cancelled),
                emptyMessage: 'Nenhum pedido cancelado.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Order> _filter(
    List<Order> orders, {
    bool active = false,
    OrderStatus? status,
  }) {
    return orders
        .where(
          (order) => active
              ? order.status.isActive
              : status == null
                  ? true
                  : order.status == status ||
                      (status == OrderStatus.cancelled && order.status == OrderStatus.expired),
        )
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

class _OrderList extends StatelessWidget {
  const _OrderList({required this.orders, required this.emptyMessage});

  final List<Order> orders;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return WHEmptyState(
        message: emptyMessage,
        actionLabel: 'Solicitar lavagem',
        onAction: () => context.push('/booking'),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.fromLTRB(20, 16, 20, 100 + MediaQuery.paddingOf(context).bottom),
      itemCount: orders.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final order = orders[index];
        return OrderCard(
          order: order,
          onTap: () => context.push('/orders/${order.id}'),
        );
      },
    );
  }
}
