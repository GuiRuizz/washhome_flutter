import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/entities/enums.dart';
import '../../../core/domain/entities/order.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers.dart';
import '../../addresses/presentation/addresses_controller.dart';
import '../../orders/presentation/orders_stream.dart';
import '../../services/presentation/catalog_controller.dart';
import '../../vehicles/presentation/vehicles_controller.dart';
import '../domain/entities/booking_state.dart';

final bookingControllerProvider =
    NotifierProvider<BookingController, BookingState>(BookingController.new);

class BookingController extends Notifier<BookingState> {
  @override
  BookingState build() => const BookingState();

  static const stepCount = 5;
  static const _stepLabels = ['Veículo', 'Serviço', 'Endereço', 'Data', 'Resumo'];
  static const _invalidStep = AppException('Selecione uma opção para continuar');

  List<String> get stepLabels => _stepLabels;

  void reset() => state = const BookingState();

  /// Preenche o fluxo com os dados de um pedido anterior (botão "Repetir pedido").
  void prefillFromOrder(Order order) {
    final scheduled = order.scheduledAt;
    state = BookingState(
      vehicleId: order.vehicle.id,
      serviceId: order.service.id,
      addOnIds: order.addOns.map((a) => a.id).toList(),
      addressId: order.address.id,
      selectedDate: DateTime(scheduled.year, scheduled.month, scheduled.day),
      selectedTime: DateTime(
        scheduled.year,
        scheduled.month,
        scheduled.day,
        scheduled.hour,
      ),
      paymentMethod: order.paymentMethod == PaymentMethod.cash ? PaymentMethod.pix : order.paymentMethod,
    );
  }

  void setVehicle(String id) => state = state.copyWith(vehicleId: id);

  void selectService(String id) => state = state.copyWith(serviceId: id);

  void toggleAddOn(String id) {
    final ids = List<String>.from(state.addOnIds);
    if (ids.contains(id)) {
      ids.remove(id);
    } else {
      ids.add(id);
    }
    state = state.copyWith(addOnIds: ids);
  }

  void setAddress(String id) => state = state.copyWith(addressId: id);

  void setDate(DateTime date) =>
      state = state.copyWith(selectedDate: date, selectedTime: null);

  void setTime(DateTime time) => state = state.copyWith(selectedTime: time);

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

  bool canContinue() {
    return switch (state.step) {
      0 => state.vehicleId != null,
      1 => state.serviceId != null,
      2 => state.addressId != null,
      3 => state.selectedDate != null && state.selectedTime != null,
      _ => true,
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
    if (state.vehicleId == null ||
        state.serviceId == null ||
        state.addressId == null ||
        state.selectedTime == null) {
      throw _invalidStep;
    }
    state = state.copyWith(submitting: true);
    try {
      final vehicles = await ref.read(vehiclesControllerProvider.future);
      final catalog = await ref.read(catalogControllerProvider.future);
      final addresses = await ref.read(addressesControllerProvider.future);

      final vehicle = vehicles.firstWhere((v) => v.id == state.vehicleId);
      final service = catalog.services.firstWhere((s) => s.id == state.serviceId);
      final addOns = catalog.addOns.where((a) => state.addOnIds.contains(a.id)).toList();
      final address = addresses.firstWhere((a) => a.id == state.addressId);
      final price = ref.read(calculatePriceProvider).forVehicle(
            service: service,
            vehicle: vehicle,
            addOns: addOns,
            discountRate: state.discountRate,
            multipliers: catalog.multipliers,
          );

      final order = Order(
        id: '',
        vehicle: vehicle,
        service: service,
        addOns: addOns,
        address: address,
        scheduledAt: state.selectedTime!,
        price: price.subtotal,
        discount: price.discount,
        total: price.total,
        paymentMethod: state.paymentMethod,
        couponCode: state.couponApplied ? state.couponCode : null,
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
}
