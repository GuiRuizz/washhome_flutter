import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';

part 'booking_state.freezed.dart';

/// Max cars in one order (same as the API's MaxOrderItems).
const maxOrderCars = 5;

/// One car of the order and what it gets.
@freezed
abstract class CarChoice with _$CarChoice {
  const factory CarChoice({
    required String vehicleId,
    String? serviceId,
    @Default(<String>[]) List<String> addOnIds,
  }) = _CarChoice;
}

@freezed
abstract class BookingState with _$BookingState {
  const factory BookingState({
    @Default(0) int step,
    @Default(<CarChoice>[]) List<CarChoice> cars,
    /// Car whose service is being picked in the "Serviço" step.
    @Default(0) int activeCar,
    String? addressId,
    /// "Agora": the API calls the available Washers right after payment.
    @Default(false) bool onDemand,
    DateTime? selectedDate,
    DateTime? selectedTime,
    String? couponCode,
    @Default(false) bool couponApplied,
    @Default(PaymentMethod.pix) PaymentMethod paymentMethod,
    @Default(false) bool submitting,
    /// Detail: a shop quotes every car instead of catalog services.
    @Default(false) bool detail,
    /// Detail shop, chosen among those free at [selectedTime].
    DetailShopCard? shop,
    /// Detail: the shop's options picked.
    @Default(<String>[]) List<String> picked,
    /// Detail: optional details for the shop.
    @Default('') String notes,
  }) = _BookingState;
}

extension BookingStateX on BookingState {
  /// The cars as the API takes them.
  List<Map<String, Object?>> get orderItems => [
        for (final c in cars) {'vehicleId': c.vehicleId, 'serviceId': c.serviceId, 'addOnIds': c.addOnIds},
      ];
}
