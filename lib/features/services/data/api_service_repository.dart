import '../../../core/domain/entities/order.dart' show TimeSlot;
import '../../../core/domain/entities/wash_service.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/service_repository.dart';

class ApiServiceRepository implements ServiceRepository {
  ApiServiceRepository(this._api);

  final ApiClient _api;
  ServiceCatalog? _cached;

  @override
  Future<ServiceCatalog> getCatalog() async {
    if (_cached != null) return _cached!;
    final data = (await _api.get('/catalog', auth: false) as Map).cast<String, dynamic>();
    final services = (data['services'] as List? ?? const [])
        .map((e) => WashService.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
    final addOns = (data['addOns'] as List? ?? const [])
        .map((e) => AddOn.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
    final multipliers = ((data['vehicleMultipliers'] as Map?) ?? const {}).map(
      (key, value) => MapEntry('$key', (value as num).toDouble()),
    );
    _cached = ServiceCatalog(
      services: services,
      addOns: addOns,
      multipliers: multipliers,
      coupons: const {},
    );
    return _cached!;
  }

  @override
  Future<List<TimeSlot>> getTimeSlots(DateTime date) async {
    final day = date.toIso8601String().split('T').first;
    final data = await _api.get('/catalog/time-slots', query: {'date': day}, auth: false);
    return (data as List)
        .map((e) => TimeSlot.fromJson((e as Map).cast<String, dynamic>()))
        .toList();
  }
}
