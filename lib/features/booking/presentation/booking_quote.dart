import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/entities/address.dart';
import '../../../core/domain/entities/vehicle.dart';
import '../../../core/domain/entities/wash_service.dart';
import '../../../core/providers.dart';
import '../../../core/utils/countries.dart';
import '../../addresses/presentation/addresses_controller.dart';
import '../../services/domain/repositories/service_repository.dart';
import '../../services/presentation/catalog_controller.dart';
import '../domain/entities/booking_state.dart';
import 'booking_controller.dart';

/// One car of the booking with its catalog data. [priceCents] is the catalog's,
/// in its currency's minor unit (null until a service is picked); the total
/// always comes from [orderQuoteProvider].
class CarLine {
  const CarLine({required this.car, this.vehicle, this.service, this.addOns = const [], this.priceCents});

  final CarChoice car;
  final Vehicle? vehicle;
  final WashService? service;
  final List<AddOn> addOns;
  final int? priceCents;
}

List<CarLine> bookingLines(BookingState state, List<Vehicle> vehicles, ServiceCatalog? catalog) => [
      for (final car in state.cars) _line(car, vehicles, catalog),
    ];

CarLine _line(CarChoice car, List<Vehicle> vehicles, ServiceCatalog? catalog) {
  final vehicle = vehicles.where((v) => v.id == car.vehicleId).firstOrNull;
  final service = catalog?.services.where((s) => s.id == car.serviceId).firstOrNull;
  final addOns = catalog?.addOns.where((a) => car.addOnIds.contains(a.id)).toList() ?? const <AddOn>[];
  final wash = service?.prices[vehicle?.type.value];
  return CarLine(
    car: car,
    vehicle: vehicle,
    service: service,
    addOns: addOns,
    priceCents: wash == null ? null : addOns.fold<int>(wash, (sum, a) => sum + a.priceCents),
  );
}

/// Where the wash happens: it sets the price and the currency.
final bookingAddressProvider = Provider.autoDispose<Address?>((ref) {
  final id = ref.watch(bookingControllerProvider.select((s) => s.addressId));
  return ref.watch(addressesControllerProvider).value?.where((a) => a.id == id).firstOrNull;
});

final bookingCatalogProvider = Provider.autoDispose<AsyncValue<ServiceCatalog>>(
  (ref) => ref.watch(catalogProvider(ref.watch(bookingAddressProvider)?.country ?? baseCountry)),
);

/// What the API charges for the booking, the same calculation as the order.
final orderQuoteProvider = FutureProvider.autoDispose<OrderQuote>((ref) {
  refetchOnResume(ref);
  // Everything the price depends on; other choices don't ask again.
  ref.watch(bookingControllerProvider.select((s) => (s.cars, s.addressId, s.couponCode, s.couponApplied)));
  final booking = ref.read(bookingControllerProvider);
  return ref.read(serviceRepositoryProvider).quote(
        items: booking.orderItems,
        addressId: booking.addressId!,
        couponCode: ref.read(bookingControllerProvider.notifier).coupon,
      );
});
