import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/domain/entities/enums.dart';

part 'booking_state.freezed.dart';

@freezed
abstract class BookingState with _$BookingState {
  const factory BookingState({
    @Default(0) int step,
    String? vehicleId,
    String? serviceId,
    @Default(<String>[]) List<String> addOnIds,
    String? addressId,
    DateTime? selectedDate,
    DateTime? selectedTime,
    String? couponCode,
    @Default(0.0) double discountRate,
    @Default(false) bool couponApplied,
    @Default(PaymentMethod.pix) PaymentMethod paymentMethod,
    @Default(false) bool submitting,
  }) = _BookingState;
}
