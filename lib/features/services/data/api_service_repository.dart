import '../../../core/domain/entities/order.dart' show TimeSlot;
import '../../../core/domain/entities/wash_service.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/time_zone.dart';
import '../domain/repositories/service_repository.dart';

class ApiServiceRepository implements ServiceRepository {
  ApiServiceRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<String>> getCountries() async {
    final data = await _api.get('/countries', auth: false);
    return [for (final c in data as List) (c as Map)['code'] as String];
  }

  @override
  Future<ServiceCatalog> getCatalog(String country) async {
    final data = (await _api.get('/catalog', query: {'country': country}, auth: false) as Map).cast<String, dynamic>();
    return ServiceCatalog(
      currency: data['currency'] as String,
      services: [
        for (final e in data['services'] as List? ?? const []) WashService.fromJson((e as Map).cast<String, dynamic>()),
      ],
      addOns: [
        for (final e in data['addOns'] as List? ?? const []) AddOn.fromJson((e as Map).cast<String, dynamic>()),
      ],
    );
  }

  @override
  Future<OrderQuote> quote({
    required List<Map<String, Object?>> items,
    required String addressId,
    String? couponCode,
  }) async {
    final data = await _api.post('/orders/quote', body: {
      'items': items,
      'addressId': addressId,
      'couponCode': ?couponCode,
    }, auth: true) as Map;
    return OrderQuote(
      currency: data['currency'] as String,
      items: [for (final price in data['items'] as List) (price as num).toInt()],
      discountCents: (data['discountCents'] as num).toInt(),
      totalCents: (data['totalCents'] as num).toInt(),
    );
  }

  @override
  Future<List<TimeSlot>> getTimeSlots(DateTime date) async {
    final day = date.toIso8601String().split('T').first;
    final data = await _api.get(
      '/catalog/time-slots',
      query: {'date': day, 'timeZone': ?await deviceTimeZone()},
      auth: false,
    );
    return (data as List)
        .map((e) => TimeSlot.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
  }
}
