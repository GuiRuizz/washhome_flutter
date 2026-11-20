import '../../../../core/domain/entities/order.dart' show TimeSlot;
import '../../../../core/domain/entities/wash_service.dart';

class ServiceCatalog {
  const ServiceCatalog({
    required this.services,
    required this.addOns,
    required this.multipliers,
    required this.coupons,
  });

  final List<WashService> services;
  final List<AddOn> addOns;
  final Map<String, double> multipliers;
  final Map<String, double> coupons;
}

abstract interface class ServiceRepository {
  Future<ServiceCatalog> getCatalog();
  Future<List<TimeSlot>> getTimeSlots(DateTime date);
}
