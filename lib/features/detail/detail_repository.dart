import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/entities/order.dart';
import '../../core/errors/app_exception.dart';
import '../../core/network/api_client.dart';
import '../../core/providers.dart';
import '../../core/utils/time_zone.dart';

typedef Json = Map<String, dynamic>;

/// A Washer's detail shop, as its owner sees it.
class DetailShop {
  DetailShop(this.json);

  final Json json;

  String get cnpj => json['cnpj'] as String? ?? '';
  String get brandName => json['brandName'] as String? ?? '';
  String get legalName => json['legalName'] as String? ?? '';
  String get cnae => json['cnae'] as String? ?? '';
  /// pending, approved or rejected.
  String get status => json['status'] as String? ?? 'pending';
  String? get rejectReason => json['rejectReason'] as String?;
  String field(String key) => json[key]?.toString() ?? '';
  int get drivers => json['drivers'] as int? ?? 1;
  List<String> get services => [for (final s in json['services'] as List? ?? const []) s as String];
}

/// Detail orders: the customer asks a shop for a quote, the shop quotes each
/// car, the customer approves by paying; the shop picks the car up and brings it back.
class DetailRepository {
  DetailRepository(this._api);

  final ApiClient _api;

  Order _order(dynamic data) => Order.fromJson((data as Map).cast<String, dynamic>());

  /// Approved shops open and free at [pickupAt] (now when null), nearest to the address first.
  Future<List<DetailShopCard>> shops({String? addressId, DateTime? pickupAt}) async {
    final data = await _api.get('/detail-shops', query: {
      'addressId': ?addressId,
      if (pickupAt != null) 'pickupAt': pickupAt.toUtc().toIso8601String(),
      'timeZone': ?await deviceTimeZone(),
    });
    return [for (final s in data as List) DetailShopCard.fromJson((s as Map).cast<String, dynamic>())];
  }

  Future<Order> request({
    required String shopId,
    /// Each car: {vehicleId, addOnIds}; the shop quotes the add-ons with the car.
    required List<Map<String, Object>> items,
    required String addressId,
    required DateTime pickupAt,
    required String paymentMethod,
    required List<String> services,
    String notes = '',
    String? couponCode,
    required String idempotencyKey,
  }) async =>
      _order(await _api.post(
        '/orders/detail',
        body: {
          'shopId': shopId,
          'items': items,
          'addressId': addressId,
          'pickupAt': pickupAt.toUtc().toIso8601String(),
          'timeZone': ?await deviceTimeZone(),
          'paymentMethod': paymentMethod,
          'services': services,
          if (notes.isNotEmpty) 'notes': notes,
          if (couponCode != null && couponCode.isNotEmpty) 'couponCode': couponCode,
        },
        auth: true,
        headers: {'Idempotency-Key': idempotencyKey},
      ));

  /// The customer takes the car back after the pickup (no refund).
  Future<Order> requestReturn(String orderId) async => _order(await _api.post('/orders/$orderId/return', auth: true));

  /// [amountsCents]: what the Washer wants to receive for each car (item id → cents).
  Future<Order> quote(String orderId, Map<String, int> amountsCents, String notes, int days) async =>
      _order(await _api.post('/orders/$orderId/quote', body: {
        'items': [
          for (final e in amountsCents.entries) {'itemId': e.key, 'amountCents': e.value},
        ],
        'notes': notes,
        'days': days,
      }, auth: true));

  Future<Order> decline(String orderId, String reason) async =>
      _order(await _api.post('/orders/$orderId/decline', body: {'reason': reason}, auth: true));

  /// The Washer's shop, or null before they open one.
  Future<DetailShop?> myShop() async {
    try {
      return DetailShop((await _api.get('/provider/detail-shop') as Map).cast<String, dynamic>());
    } on NotFoundException {
      return null;
    }
  }

  /// Hours, drivers and options: the shop changes them at any time, even after approval.
  Future<DetailShop> saveSettings(Json body) async =>
      DetailShop((await _api.put('/provider/detail-shop/settings', body: body) as Map).cast<String, dynamic>());

  Future<DetailShop> saveShop(Json body) async =>
      DetailShop((await _api.put('/provider/detail-shop', body: body) as Map).cast<String, dynamic>());
}

final detailRepositoryProvider = Provider<DetailRepository>((ref) => DetailRepository(ref.read(apiClientProvider)));

/// Shops free at a pickup time (null: now), for the booking and services pages.
final detailShopsProvider = FutureProvider.autoDispose.family<List<DetailShopCard>, (String?, DateTime?)>(
  (ref, key) => ref.read(detailRepositoryProvider).shops(addressId: key.$1, pickupAt: key.$2),
);

final myDetailShopProvider = FutureProvider.autoDispose<DetailShop?>((ref) => ref.read(detailRepositoryProvider).myShop());
