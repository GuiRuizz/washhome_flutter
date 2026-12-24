import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/order.dart';
import 'package:washhome_flutter/features/booking/presentation/booking_controller.dart';

void main() {
  test('detail booking needs no service, no wash-now, a shop and notes', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final booking = container.read(bookingControllerProvider.notifier);

    booking.reset(detail: true);
    expect(booking.stepLabels, ['Veículo', 'Serviço', 'Endereço', 'Data', 'Loja', 'Resumo']);
    booking.toggleCar('car-1');
    expect(booking.canContinue(1), isTrue);
    booking.setOnDemand();
    expect(booking.canContinue(3), isFalse);
    booking.setTime(DateTime(2030, 1, 2, 10));
    expect(booking.canContinue(3), isTrue);
    expect(booking.canContinue(4), isFalse);
    booking.setShop(const DetailShopCard(id: 'shop-1', brandName: 'Costa Detail', services: ['Polimento']));
    expect(booking.canContinue(4), isTrue);
    expect(booking.canContinue(5), isFalse);
    booking.togglePicked('Polimento');
    expect(booking.canContinue(5), isTrue);
    booking.togglePicked('Polimento');
    expect(booking.canContinue(5), isFalse, reason: 'at least one of the shop options');

    // A new pickup time can make the shop busy: pick it again.
    booking.setTime(DateTime(2030, 1, 2, 14));
    expect(container.read(bookingControllerProvider).shop, isNull);
    expect(container.read(bookingControllerProvider).picked, isEmpty);

    // Picking a catalog service leaves detail.
    booking.selectService('srv-simples');
    expect(booking.stepLabels.length, 5);
  });
}
