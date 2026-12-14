import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/core/domain/entities/vehicle.dart';
import 'package:washhome_flutter/core/domain/entities/wash_service.dart';
import 'package:washhome_flutter/features/booking/domain/entities/booking_state.dart';
import 'package:washhome_flutter/features/booking/presentation/booking_controller.dart';
import 'package:washhome_flutter/features/booking/presentation/booking_quote.dart';
import 'package:washhome_flutter/features/services/domain/repositories/service_repository.dart';

const _catalog = ServiceCatalog(
  services: [
    WashService(id: 'simples', name: 'Simples', description: '', durationMin: 40, basePrice: 40),
    WashService(id: 'completa', name: 'Completa', description: '', durationMin: 70, basePrice: 70),
  ],
  addOns: [AddOn(id: 'motor', name: 'Motor', price: 40)],
  multipliers: {'sedan': 1.15, 'suv': 1.3},
  coupons: {},
);

const _vehicles = [
  Vehicle(id: 'civic', brand: 'Honda', model: 'Civic', color: '', plate: '', type: VehicleType.sedan),
  Vehicle(id: 'compass', brand: 'Jeep', model: 'Compass', color: '', plate: '', type: VehicleType.suv),
];

void main() {
  test('prices each car by its own rule and the coupon on the sum', () {
    const state = BookingState(
      cars: [
        CarChoice(vehicleId: 'civic', serviceId: 'completa', addOnIds: ['motor']),
        CarChoice(vehicleId: 'compass', serviceId: 'simples'),
      ],
      discountRate: 0.1,
    );
    final quote = quoteBooking(state, _vehicles, _catalog);

    expect(quote.priced, isTrue);
    expect(quote.lines.map((l) => l.price), [120.5, 52.0]);
    expect(quote.subtotal, 172.5);
    expect(quote.discount, 17.25);
    expect(quote.total, 155.25);
  });

  test('a car without a service is not priced yet', () {
    const state = BookingState(cars: [CarChoice(vehicleId: 'civic')]);
    expect(quoteBooking(state, _vehicles, _catalog).priced, isFalse);
  });

  test('cars are capped and a new car starts with the first service', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final booking = container.read(bookingControllerProvider.notifier);

    booking.toggleCar('v0');
    booking.selectService('completa');
    for (var i = 1; i <= maxOrderCars; i++) {
      booking.toggleCar('v$i');
    }
    final cars = container.read(bookingControllerProvider).cars;
    expect(cars, hasLength(maxOrderCars));
    expect(cars.every((c) => c.serviceId == 'completa'), isTrue);

    booking.toggleCar('v0');
    expect(container.read(bookingControllerProvider).cars.map((c) => c.vehicleId), isNot(contains('v0')));
  });
}
