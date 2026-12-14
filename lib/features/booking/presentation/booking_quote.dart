import '../../../core/domain/entities/vehicle.dart';
import '../../../core/domain/entities/wash_service.dart';
import '../../services/domain/repositories/service_repository.dart';
import '../../services/domain/usecases/calculate_price.dart';
import '../domain/entities/booking_state.dart';

/// One car of the booking with its catalog data and price (null until priced).
class CarLine {
  const CarLine({required this.car, this.vehicle, this.service, this.addOns = const [], this.price});

  final CarChoice car;
  final Vehicle? vehicle;
  final WashService? service;
  final List<AddOn> addOns;
  final double? price;
}

class BookingQuote {
  const BookingQuote(this.lines, this.subtotal, this.discount);

  final List<CarLine> lines;
  final double subtotal;
  final double discount;

  double get total => subtotal - discount;
  bool get priced => lines.isNotEmpty && lines.every((l) => l.price != null);
}

/// Each car priced by its own rule and the coupon on the sum, in cents:
/// the same math as the API, so the screen shows what will be charged.
BookingQuote quoteBooking(
  BookingState state,
  List<Vehicle> vehicles,
  ServiceCatalog? catalog, [
  CalculatePrice calculate = const CalculatePrice(),
]) {
  final lines = [
    for (final car in state.cars) _line(car, vehicles, catalog, calculate),
  ];
  final subtotalCents = lines.fold<int>(0, (sum, l) => sum + ((l.price ?? 0) * 100).round());
  final discountCents = (subtotalCents * state.discountRate.clamp(0.0, 1.0)).round();
  return BookingQuote(lines, subtotalCents / 100, discountCents / 100);
}

CarLine _line(CarChoice car, List<Vehicle> vehicles, ServiceCatalog? catalog, CalculatePrice calculate) {
  final vehicle = vehicles.where((v) => v.id == car.vehicleId).firstOrNull;
  final service = catalog?.services.where((s) => s.id == car.serviceId).firstOrNull;
  final addOns = catalog?.addOns.where((a) => car.addOnIds.contains(a.id)).toList() ?? const <AddOn>[];
  final price = vehicle == null || service == null
      ? null
      : calculate
          .forVehicle(service: service, vehicle: vehicle, addOns: addOns, multipliers: catalog?.multipliers)
          .subtotal;
  return CarLine(car: car, vehicle: vehicle, service: service, addOns: addOns, price: price);
}
