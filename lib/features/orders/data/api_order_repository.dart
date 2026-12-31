import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:async';

import '../../../core/domain/entities/enums.dart';
import '../../../core/domain/entities/order.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/time_zone.dart';
import '../../services/domain/repositories/service_repository.dart' show OrderQuote;
import '../domain/repositories/order_repository.dart';

class ApiOrderRepository implements OrderRepository {
  ApiOrderRepository(this._api);

  final ApiClient _api;
  final _controller = StreamController<List<Order>>.broadcast();
  List<Order> _cache = const [];
  Timer? _timer;

  @override
  Stream<List<Order>> watchOrders() async* {
    yield await getOrders();
    _ensurePolling();
    yield* _controller.stream;
  }

  void _ensurePolling() {
    _timer ??= Timer.periodic(const Duration(seconds: 10), (_) async {
      try {
        await getOrders();
      } catch (_) {}
    });
  }

  @override
  Future<List<Order>> getOrders() async {
    final data = await _api.get('/orders');
    final cached = {for (final o in _cache) o.id: o};
    final list = (data as List).map((e) {
      final order = Order.fromJson((e as Map).cast<String, dynamic>());
      // The list leaves out the completion fields; keep those from the last
      // detail fetch while the status is the same, or polling would wipe them.
      final old = cached[order.id];
      if (old == null || old.status != order.status) return order;
      return order.copyWith(
        completionCode: old.completionCode,
        completionAttemptsLeft: old.completionAttemptsLeft,
        completionDispute: old.completionDispute,
      );
    }).toList();
    _cache = list;
    if (!_controller.isClosed) _controller.add(list);
    return list;
  }

  @override
  Future<Order?> getOrder(String id) async {
    try {
      final data = await _api.get('/orders/$id');
      final order = Order.fromJson((data as Map).cast<String, dynamic>());
      _upsert(order);
      return order;
    } catch (_) {
      for (final order in _cache) {
        if (order.id == id) return order;
      }
      return null;
    }
  }

  @override
  Future<Order> createOrder({
    required List<Map<String, Object?>> items,
    required String addressId,
    required DateTime? scheduledAt,
    required PaymentMethod paymentMethod,
    required OrderQuote seen,
    String? couponCode,
  }) async {
    final data = await _api.post('/orders', body: {
      'items': items,
      'addressId': addressId,
      'kind': scheduledAt == null ? 'on_demand' : 'scheduled',
      'scheduledAt': ?scheduledAt?.toUtc().toIso8601String(),
      'timeZone': ?await deviceTimeZone(),
      'paymentMethod': paymentMethod.value,
      'couponCode': ?couponCode,
      'expectedTotalCents': seen.totalCents,
      'expectedCurrency': seen.currency,
    }, auth: true);
    final created = Order.fromJson((data as Map).cast<String, dynamic>());
    _upsert(created);
    return created;
  }

  @override
  Future<Order> updateOrder(Order order) async {
    // Generic update is not exposed by the API; refresh from server.
    return (await getOrder(order.id)) ?? order;
  }

  @override
  Future<void> addReview(String orderId, Review review) async {
    await _api.post('/orders/$orderId/review', body: {
      'rating': review.rating,
      'tags': review.tags,
      'comment': review.comment ?? '',
    }, auth: true);
  }

  @override
  Future<Review?> getReview(String orderId) async {
    try {
      final data = await _api.get('/orders/$orderId/review');
      return Review.fromJson((data as Map).cast<String, dynamic>());
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> advanceStatuses() async {
    // Server controls status transitions.
    await getOrders();
  }

  @override
  Future<Order> addPhotos(String orderId, String itemId, List<XFile> photos) async {
    final form = FormData.fromMap({
      'itemId': itemId,
      'photos': [
        for (final photo in photos)
          MultipartFile.fromBytes(await photo.readAsBytes(), filename: photo.name),
      ],
    });
    final data = await _api.upload('/orders/$orderId/photos', form);
    final order = Order.fromJson((data as Map).cast<String, dynamic>());
    _upsert(order);
    return order;
  }

  void _upsert(Order order) {
    final list = List<Order>.from(_cache);
    final index = list.indexWhere((o) => o.id == order.id);
    if (index >= 0) {
      list[index] = order;
    } else {
      list.insert(0, order);
    }
    _cache = list;
    if (!_controller.isClosed) _controller.add(list);
  }
}
