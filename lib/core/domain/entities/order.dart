import 'package:freezed_annotation/freezed_annotation.dart';
import 'address.dart';
import 'enums.dart';
import 'vehicle.dart';
import 'wash_service.dart';

part 'order.freezed.dart';
part 'order.g.dart';

@freezed
abstract class Washer with _$Washer {
  const factory Washer({
    required String id,
    required String name,
    String? photoUrl,
    @Default(4.9) double rating,
    required String phone,
    @Default('Furgão equipado') String tools,
    @Default(-23.5610) double lat,
    @Default(-46.6550) double lng,
  }) = _Washer;

  factory Washer.fromJson(Map<String, dynamic> json) => _$WasherFromJson(json);
}

@freezed
abstract class TimeSlot with _$TimeSlot {
  const factory TimeSlot({
    required DateTime start,
    @Default(true) bool available,
  }) = _TimeSlot;

  factory TimeSlot.fromJson(Map<String, dynamic> json) => _$TimeSlotFromJson(json);
}

@freezed
abstract class Order with _$Order {
  const factory Order({
    required String id,
    required Vehicle vehicle,
    required WashService service,
    @Default(<AddOn>[]) List<AddOn> addOns,
    required Address address,
    required DateTime scheduledAt,
    required double price,
    @Default(0.0) double discount,
    required double total,
    required PaymentMethod paymentMethod,
    @Default(OrderStatus.requested) OrderStatus status,
    Washer? washer,
    required DateTime createdAt,
    String? couponCode,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

@freezed
abstract class Review with _$Review {
  const factory Review({
    required String orderId,
    required int rating,
    @Default(<String>[]) List<String> tags,
    String? comment,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
}
