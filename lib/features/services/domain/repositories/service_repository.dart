import '../../../../core/domain/entities/order.dart' show TimeSlot;
import '../../../../core/domain/entities/wash_service.dart';

/// What is on sale in a country, already priced in its currency by the API.
class ServiceCatalog {
  const ServiceCatalog({required this.currency, required this.services, required this.addOns});

  final String currency;
  final List<WashService> services;
  final List<AddOn> addOns;
}

/// An order priced by the API, in the currency's minor unit.
class OrderQuote {
  const OrderQuote({
    required this.currency,
    required this.items,
    required this.discountCents,
    required this.totalCents,
  });

  final String currency;

  /// One price per car, in the order of the request.
  final List<int> items;
  final int discountCents;
  final int totalCents;
}

abstract interface class ServiceRepository {
  /// Codes of the countries where washes are on sale.
  Future<List<String>> getCountries();
  Future<ServiceCatalog> getCatalog(String country);

  /// [items]: each car as {vehicleId, serviceId, addOnIds}.
  Future<OrderQuote> quote({
    required List<Map<String, Object?>> items,
    required String addressId,
    String? couponCode,
  });
  Future<List<TimeSlot>> getTimeSlots(DateTime date);
}
