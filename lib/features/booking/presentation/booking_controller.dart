import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/entities/enums.dart';
import '../../../core/domain/entities/order.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/network/api_client.dart';
import '../../../core/providers.dart';
import '../../addresses/presentation/addresses_controller.dart';
import '../../detail/detail_repository.dart';
import '../../orders/presentation/orders_stream.dart';
import '../../services/presentation/catalog_controller.dart';
import '../../vehicles/presentation/vehicles_controller.dart';
import '../domain/entities/booking_state.dart';
import 'booking_quote.dart';
import '../../../core/features/feature_flags.dart';

final bookingControllerProvider =
    NotifierProvider<BookingController, BookingState>(BookingController.new);

class BookingController extends Notifier<BookingState> {
  @override
  BookingState build() => const BookingState();

  static const _stepLabels = ['Veículo', 'Serviço', 'Endereço', 'Data', 'Resumo'];
  static const _detailLabels = ['Veículo', 'Serviço', 'Endereço', 'Data', 'Loja', 'Resumo'];
  static const _invalidStep = AppException('Selecione uma opção para continuar');

  List<String> get stepLabels => state.detail ? _detailLabels : _stepLabels;
  int get stepCount => stepLabels.length;

  String _idempotencyKey = ApiClient.idempotencyKey();

  void reset({bool detail = false}) {
    _idempotencyKey = ApiClient.idempotencyKey();
    state = BookingState(detail: detail);
  }

  /// Preenche o fluxo com os dados de um pedido anterior (botão "Repetir pedido").
  void prefillFromOrder(Order order) {
    state = BookingState(
      cars: [
        for (final item in order.items)
          CarChoice(
            vehicleId: item.vehicle.id,
            serviceId: item.service.id,
            addOnIds: item.addOns.map((a) => a.id).toList(),
          ),
      ],
      addressId: order.address.id,
      paymentMethod: order.paymentMethod == PaymentMethod.cash ? PaymentMethod.pix : order.paymentMethod,
    );
  }

  /// Adds or removes a car (up to [maxOrderCars]); a new car starts with the
  /// first car's service.
  void toggleCar(String vehicleId) {
    final cars = state.cars;
    if (cars.any((c) => c.vehicleId == vehicleId)) {
      state = state.copyWith(cars: cars.where((c) => c.vehicleId != vehicleId).toList(), activeCar: 0);
    } else if (cars.length < maxOrderCars) {
      state = state.copyWith(
        cars: [...cars, CarChoice(vehicleId: vehicleId, serviceId: cars.firstOrNull?.serviceId)],
      );
    }
  }

  void setActiveCar(int index) => state = state.copyWith(activeCar: index);

  void _updateActive(CarChoice Function(CarChoice car) change) {
    final cars = [...state.cars];
    if (cars.isEmpty) return;
    final i = state.activeCar.clamp(0, cars.length - 1);
    cars[i] = change(cars[i]);
    state = state.copyWith(cars: cars);
  }

  void selectService(String id) {
    state = state.copyWith(detail: false, shop: null);
    _updateActive((car) => car.copyWith(serviceId: id));
  }

  /// Detail has no "wash now": the shop quotes first.
  void selectDetail() => state = state.copyWith(detail: true, onDemand: false);

  void setShop(DetailShopCard shop) {
    if (shop.id != state.shop?.id) state = state.copyWith(shop: shop, picked: const []);
  }

  void togglePicked(String name) => state = state.copyWith(
        picked: state.picked.contains(name) ? state.picked.where((p) => p != name).toList() : [...state.picked, name],
      );

  void setNotes(String notes) => state = state.copyWith(notes: notes);

  void toggleAddOn(String id) => _updateActive(
        (car) => car.copyWith(
          addOnIds: car.addOnIds.contains(id)
              ? car.addOnIds.where((a) => a != id).toList()
              : [...car.addOnIds, id],
        ),
      );

  void setAddress(String id) => state = state.copyWith(addressId: id);

  void setDate(DateTime date) =>
      state = state.copyWith(selectedDate: date, selectedTime: null);

  void setTime(DateTime time) =>
      state = state.copyWith(selectedTime: time, onDemand: false, shop: null, picked: const []);

  void setOnDemand() => state = state.copyWith(onDemand: true, selectedTime: null);

  void setPaymentMethod(PaymentMethod method) =>
      state = state.copyWith(paymentMethod: method);

  void setCouponCode(String code) => state = state.copyWith(
        couponCode: code,
        couponApplied: false,
        discountRate: 0,
      );

  Future<String?> applyCoupon() async {
    if (state.couponCode == null || state.couponCode!.trim().isEmpty) {
      return 'Informe o código do cupom';
    }
    try {
      final result =
          await ref.read(paymentRepositoryProvider).validateCoupon(state.couponCode!);
      if (!result.valid) return result.message ?? 'Cupom inválido';
      state = state.copyWith(couponApplied: true, discountRate: result.rate);
      return null;
    } on AppException catch (e) {
      return e.message;
    }
  }

  bool canContinue([int? step]) {
    return switch (step ?? state.step) {
      0 => state.cars.isNotEmpty,
      1 => state.detail ? state.cars.isNotEmpty : state.cars.every((c) => c.serviceId != null),
      2 => state.addressId != null,
      3 => state.selectedTime != null || (state.onDemand && !state.detail),
      4 when state.detail => state.shop != null,
      _ => !state.detail || state.picked.isNotEmpty,
    };
  }

  String? next() {
    if (!canContinue()) return _invalidStep.message;
    if (state.step < stepCount - 1) {
      state = state.copyWith(step: state.step + 1);
    }
    return null;
  }

  void previous() {
    if (state.step > 0) state = state.copyWith(step: state.step - 1);
  }

  void goToStep(int step) {
    if (step >= 0 && step < stepCount) state = state.copyWith(step: step);
  }

  Future<Order> confirm() async {
    if (!canContinueAll()) throw _invalidStep;
    state = state.copyWith(submitting: true);
    try {
      final coupon = state.couponApplied && ref.read(featureOnProvider(Feature.coupons)) ? state.couponCode : null;
      if (state.detail) {
        final order = await ref.read(detailRepositoryProvider).request(
              shopId: state.shop!.id,
              items: [
                for (final c in state.cars) {'vehicleId': c.vehicleId, 'addOnIds': c.addOnIds},
              ],
              addressId: state.addressId!,
              pickupAt: state.selectedTime!,
              paymentMethod: state.paymentMethod.value,
              services: state.picked,
              notes: state.notes.trim(),
              couponCode: coupon,
              idempotencyKey: _idempotencyKey,
            );
        ref.invalidate(ordersStreamProvider);
        state = state.copyWith(submitting: false);
        return order;
      }
      final vehicles = await ref.read(vehiclesControllerProvider.future);
      final catalog = await ref.read(catalogControllerProvider.future);
      final addresses = await ref.read(addressesControllerProvider.future);
      final quote = quoteBooking(state, vehicles, catalog, ref.read(calculatePriceProvider));
      if (!quote.priced) throw _invalidStep;
      final first = quote.lines.first;
      final order = Order(
        id: '',
        vehicle: first.vehicle!,
        service: first.service!,
        address: addresses.firstWhere((a) => a.id == state.addressId),
        // Ignored by the API for on-demand orders.
        scheduledAt: state.selectedTime ?? DateTime.now(),
        kind: state.onDemand ? 'on_demand' : 'scheduled',
        items: [
          for (final line in quote.lines)
            OrderItem(
              id: '',
              vehicle: line.vehicle!,
              service: line.service!,
              addOns: line.addOns,
              price: line.price!,
            ),
        ],
        price: quote.subtotal,
        discount: quote.discount,
        total: quote.total,
        paymentMethod: state.paymentMethod,
        couponCode: coupon,
        createdAt: DateTime.now(),
      );
      final created = await ref.read(orderRepositoryProvider).createOrder(order);
      ref.invalidate(ordersStreamProvider);
      state = state.copyWith(submitting: false);
      return created;
    } catch (_) {
      state = state.copyWith(submitting: false);
      rethrow;
    }
  }

  bool canContinueAll() => List.generate(stepCount, canContinue).every((ok) => ok);

}
