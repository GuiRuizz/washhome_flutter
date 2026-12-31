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
    /// Washer only: their share. Prices above come as zero for Washers.
    @Default(0.0) double earnings,
    /// Of every price of the order; fixed when it was placed.
    @Default('BRL') String currency,
    required PaymentMethod paymentMethod,
    @Default('pending') String paymentStatus,
    @Default(OrderStatus.requested) OrderStatus status,
    Washer? washer,
    required DateTime createdAt,
    String? couponCode,
    /// Every car of the order; vehicle/service above repeat the first one.
    @Default(<OrderItem>[]) List<OrderItem> items,
    /// `scheduled` or `on_demand`.
    @Default('scheduled') String kind,
    /// While requested: when the order expires if no Washer accepts it.
    DateTime? respondBy,
    String? cancellationReason,
    /// Customer only, while washing: the code the Washer needs to finish.
    String? completionCode,
    /// Before (customer) and after (Washer) evidence photos.
    @Default(<ServicePhoto>[]) List<ServicePhoto> photos,
    /// Washer only, while washing. 0 = code locked, support review only.
    int? completionAttemptsLeft,
    CompletionDispute? completionDispute,
    /// What the customer asked for (detail: the work they want).
    String? notes,
    /// Detail: the shop's options the customer picked.
    @Default(<String>[]) List<String> detailServices,
    /// Washer only: the customer's coupon lowers their share.
    @Default(false) bool hasCoupon,
    /// Detail orders: the shop and its quote (valid until respondBy while quoted).
    DetailShopCard? shop,
    String? quoteNotes,
    /// Days until the car is back.
    int? quoteDays,
    /// The customer asked for the car back before the work was done.
    DateTime? returnRequestedAt,
  }) = _Order;

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
}

/// A detail shop as customers see it.
@freezed
abstract class DetailShopCard with _$DetailShopCard {
  const factory DetailShopCard({
    required String id,
    required String brandName,
    @Default('') String district,
    @Default('') String city,
    @Default('') String state,
    double? distanceKm,
    /// The shop's options the customer picks from; the shop quotes them.
    @Default(<String>[]) List<String> services,
  }) = _DetailShopCard;

  factory DetailShopCard.fromJson(Map<String, dynamic> json) => _$DetailShopCardFromJson(json);
}

@freezed
abstract class OrderItem with _$OrderItem {
  const factory OrderItem({
    required String id,
    required Vehicle vehicle,
    required WashService service,
    @Default(<AddOn>[]) List<AddOn> addOns,
    required double price,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);
}

@freezed
abstract class ServicePhoto with _$ServicePhoto {
  const factory ServicePhoto({
    required String id,
    /// `before` or `after`.
    required String stage,
    /// API path, e.g. `orders/WH-1/photos/:id` (needs the session token).
    required String url,
    required DateTime createdAt,
    String? orderItemId,
  }) = _ServicePhoto;

  factory ServicePhoto.fromJson(Map<String, dynamic> json) => _$ServicePhotoFromJson(json);
}

/// Washer asked support to finish the order without the customer's code.
@freezed
abstract class CompletionDispute with _$CompletionDispute {
  const factory CompletionDispute({
    required String id,
    /// pending, approved, rejected or closed.
    required String status,
    @Default('') String reason,
    String? reviewNote,
    required DateTime createdAt,
    /// API paths, like ServicePhoto.url.
    @Default(<String>[]) List<String> photos,
  }) = _CompletionDispute;

  factory CompletionDispute.fromJson(Map<String, dynamic> json) => _$CompletionDisputeFromJson(json);
}

extension OrderX on Order {
  bool get isOnDemand => kind == 'on_demand';
  bool get isDetail => kind == 'detail';

  /// The status in which the Washer finishes with the customer's code.
  OrderStatus get finalStage => isDetail ? OrderStatus.delivering : OrderStatus.washing;

  int get progressIndex => status.progressIndexIn(kind);

  /// 0..1 along the order's steps.
  double get progress => (progressIndex + 1) / OrderStatus.progressionFor(kind).length;

  /// Paid online and still has something to pay.
  bool get needsPayment =>
      paymentMethod != PaymentMethod.cash &&
      status != OrderStatus.cancelled &&
      status != OrderStatus.expired &&
      paymentStatus != 'paid' &&
      paymentStatus != 'refunded' &&
      // A detail order is paid only to approve the shop's quote.
      (!isDetail || status == OrderStatus.quoted);

  /// Headline: the service, or how many cars the order has.
  String get title => isDetail
      ? (items.length > 1 ? 'Detail de ${items.length} carros' : 'Detail')
      : items.length > 1
          ? 'Lavagem de ${items.length} carros'
          : service.name;

  /// The order's cars on one line.
  String get vehiclesLabel => items.length > 1
      ? items.map((i) => i.vehicle.displayName).join(', ')
      : '${vehicle.displayName} · ${vehicle.plate}';
}

extension OrderItemX on OrderItem {
  /// "Lavagem Completa + Limpeza de motor".
  String get serviceLabel => [service.name, ...addOns.map((a) => a.name)].join(' + ');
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
