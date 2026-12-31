import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/address.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/core/domain/entities/vehicle.dart';
import 'package:washhome_flutter/core/domain/entities/wash_service.dart';
import 'package:washhome_flutter/core/errors/app_exception.dart';
import 'package:washhome_flutter/core/network/api_client.dart';
import 'package:washhome_flutter/core/providers.dart';
import 'package:washhome_flutter/core/storage/app_storage.dart';
import 'package:washhome_flutter/features/booking/domain/entities/booking_state.dart';
import 'package:washhome_flutter/features/booking/presentation/booking_controller.dart';
import 'package:washhome_flutter/features/booking/presentation/booking_quote.dart';
import 'package:washhome_flutter/features/payments/data/api_payment_repository.dart';
import 'package:washhome_flutter/features/services/domain/repositories/service_repository.dart';

const _catalog = ServiceCatalog(
  currency: 'USD',
  services: [
    WashService(id: 'simples', name: 'Simples', description: '', durationMin: 40, basePrice: 40, prices: {'sedan': 1840, 'suv': 2080}),
    WashService(id: 'completa', name: 'Completa', description: '', durationMin: 70, basePrice: 70, prices: {'sedan': 3220, 'suv': 3640}),
  ],
  addOns: [AddOn(id: 'motor', name: 'Motor', price: 40, priceCents: 1600)],
);

const _vehicles = [
  Vehicle(id: 'civic', brand: 'Honda', model: 'Civic', color: '', plate: '', type: VehicleType.sedan),
  Vehicle(id: 'compass', brand: 'Jeep', model: 'Compass', color: '', plate: '', type: VehicleType.suv),
];

Address _address(String id, String country) => Address(
      id: id, label: id, kind: AddressKind.home, street: 'Rua', number: '1', city: 'C', state: 'S', zip: '1', //
      lat: 0, lng: 0, country: country,
    );

class _FakeApi extends ApiClient {
  _FakeApi() : super(AppStorage());

  int total = 4600;
  final bodies = <String, Map<String, dynamic>>{};

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? query, bool auth = true}) async => [];

  @override
  Future<dynamic> post(String path, {Object? body, bool auth = false, Map<String, String>? headers}) async {
    bodies[path] = (body as Map).cast();
    if (path == '/orders/quote') {
      return {'currency': 'USD', 'items': [total], 'subtotalCents': total, 'discountCents': 0, 'totalCents': total};
    }
    if (bodies[path]!['expectedTotalCents'] != total) throw const AppException('o preço mudou', code: 'price_changed');
    return jsonDecode(File('test/fixtures/order.json').readAsStringSync());
  }
}

void main() {
  test('each car shows the price the API sent for its type, plus its add-ons', () {
    const state = BookingState(
      cars: [
        CarChoice(vehicleId: 'civic', serviceId: 'completa', addOnIds: ['motor']),
        CarChoice(vehicleId: 'compass', serviceId: 'simples'),
        CarChoice(vehicleId: 'civic'),
      ],
    );
    expect(bookingLines(state, _vehicles, _catalog).map((l) => l.priceCents), [4820, 2080, null]);
  });

  test('abroad there is no Pix and no Detail', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final booking = container.read(bookingControllerProvider.notifier);
    BookingState state() => container.read(bookingControllerProvider);

    booking.selectDetail();
    booking.setAddress(_address('sp', 'BR'));
    expect((state().detail, state().paymentMethod), (true, PaymentMethod.pix));
    booking.setAddress(_address('miami', 'US'));
    expect((state().detail, state().paymentMethod), (false, PaymentMethod.creditCard));
    expect(ApiPaymentRepository(_FakeApi()).getMethods('USD'), [PaymentMethod.creditCard]);
  });

  test('an order goes out with the total the customer saw, and is refused when it changed', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final api = _FakeApi();
    final container = ProviderContainer(overrides: [apiClientProvider.overrideWithValue(api)]);
    addTearDown(container.dispose);
    final booking = container.read(bookingControllerProvider.notifier);
    booking.toggleCar('civic');
    booking.selectService('completa');
    booking.setAddress(_address('miami', 'US'));
    booking.setOnDemand();

    final sub = container.listen(orderQuoteProvider, (_, _) {});
    addTearDown(sub.close);
    final seen = await container.read(orderQuoteProvider.future);
    api.total = 5060;
    await expectLater(
      booking.confirm(seen),
      throwsA(isA<AppException>().having((e) => e.code, 'code', 'price_changed')),
    );

    await booking.confirm(await container.refresh(orderQuoteProvider.future));
    final sent = api.bodies['/orders']!;
    expect((sent['expectedTotalCents'], sent['expectedCurrency']), (5060, 'USD'));
    expect((sent['kind'], sent['paymentMethod']), ('on_demand', 'creditCard'));
    expect(sent.containsKey('scheduledAt'), isFalse);
    booking.reset();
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
