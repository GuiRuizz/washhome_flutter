import 'dart:math';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../orders/domain/repositories/order_repository.dart';
import '../domain/repositories/tracking_repository.dart';

/// Emulates the washer moving towards the service address every 3 seconds.
class MockTrackingRepository implements TrackingRepository {
  const MockTrackingRepository(this._orders);

  final OrderRepository _orders;

  @override
  Stream<Washer?> watchWasherPosition(String orderId) async* {
    final order = await _orders.getOrder(orderId);
    if (order == null || order.washer == null) {
      yield null;
      return;
    }
    var step = 0;
    final washer = order.washer!;
    while (true) {
      final t = min(step / 12, 1.0);
      final lat = washer.lat + (order.address.lat - washer.lat) * t;
      final lng = washer.lng + (order.address.lng - washer.lng) * t;
      yield washer.copyWith(lat: lat, lng: lng);
      if (t >= 1) return;
      step++;
      await Future<void>.delayed(const Duration(seconds: 3));
    }
  }

  @override
  Future<void> cancelOrder(String orderId) async {
    final order = await _orders.getOrder(orderId);
    if (order == null) return;
    await _orders.updateOrder(order.copyWith(status: OrderStatus.cancelled));
  }
}
