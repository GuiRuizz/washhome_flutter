import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/entities/order.dart';
import '../../../core/providers.dart';

final ordersStreamProvider = StreamProvider<List<Order>>((ref) {
  return ref.read(orderRepositoryProvider).watchOrders();
});

/// Point lookup used by success/tracking/detail pages, where the stream may
/// not have emitted the newly created order yet.
final orderDetailsProvider = FutureProvider.family<Order?, String>((ref, id) {
  return ref.read(orderRepositoryProvider).getOrder(id);
});

final reviewProvider = FutureProvider.family<Review?, String>((ref, orderId) {
  return ref.read(orderRepositoryProvider).getReview(orderId);
});

/// Combines the initial lookup with repository updates so tracking and detail
/// pages always show the latest status.
final liveOrderProvider = StreamProvider.family<Order?, String>((ref, id) async* {
  final initial = await ref.read(orderRepositoryProvider).getOrder(id);
  yield initial;
  await for (final orders in ref.read(orderRepositoryProvider).watchOrders()) {
    for (final order in orders) {
      if (order.id == id) yield order;
    }
  }
});
