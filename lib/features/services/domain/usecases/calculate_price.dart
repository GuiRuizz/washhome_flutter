import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/domain/entities/wash_service.dart';

class PriceBreakdown {
  const PriceBreakdown({
    required this.servicePrice,
    required this.addOnsTotal,
    required this.subtotal,
    required this.discount,
    required this.total,
    required this.multiplier,
    required this.durationMin,
  });

  final double servicePrice;
  final double addOnsTotal;
  final double subtotal;
  final double discount;
  final double total;
  final double multiplier;
  final int durationMin;
}

/// Pure price calculation used by the catalog, booking flow and tests.
class CalculatePrice {
  const CalculatePrice();

  PriceBreakdown call({
    required WashService service,
    required VehicleType vehicleType,
    List<AddOn> addOns = const [],
    double discountRate = 0,
    Map<String, double>? multipliers,
  }) {
    final multiplier = multipliers?[vehicleType.value] ?? vehicleType.multiplier;
    final servicePrice = _round(service.basePrice * multiplier);
    final addOnsTotal = _round(addOns.fold<double>(0, (sum, item) => sum + item.price));
    final subtotal = _round(servicePrice + addOnsTotal);
    final discount = _round(subtotal * discountRate.clamp(0.0, 1.0));
    return PriceBreakdown(
      servicePrice: servicePrice,
      addOnsTotal: addOnsTotal,
      subtotal: subtotal,
      discount: discount,
      total: _round(subtotal - discount),
      multiplier: multiplier,
      durationMin: service.durationMin,
    );
  }

  double _round(double value) => double.parse(value.toStringAsFixed(2));

  /// Convenience overload accepting a full vehicle entity.
  PriceBreakdown forVehicle({
    required WashService service,
    required Vehicle vehicle,
    List<AddOn> addOns = const [],
    double discountRate = 0,
    Map<String, double>? multipliers,
  }) {
    return call(
      service: service,
      vehicleType: vehicle.type,
      addOns: addOns,
      discountRate: discountRate,
      multipliers: multipliers,
    );
  }
}
