import 'dart:async';

import '../../../core/domain/entities/order.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/tracking_repository.dart';

class ApiTrackingRepository implements TrackingRepository {
  ApiTrackingRepository(this._api);

  final ApiClient _api;

  @override
  Stream<Washer?> watchWasherPosition(String orderId) async* {
    while (true) {
      try {
        final data = await _api.get('/orders/$orderId');
        final order = Order.fromJson((data as Map).cast<String, dynamic>());
        yield order.washer;
        if (!order.status.isActive) return;
      } catch (_) {
        // Keep polling; transient network errors shouldn't kill tracking.
      }
      await Future<void>.delayed(const Duration(seconds: 5));
    }
  }

  @override
  Future<void> cancelOrder(String orderId) async {
    await _api.post('/orders/$orderId/cancel', body: {'reason': ''}, auth: true);
  }
}
