// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Washer _$WasherFromJson(Map<String, dynamic> json) => _Washer(
  id: json['id'] as String,
  name: json['name'] as String,
  photoUrl: json['photoUrl'] as String?,
  rating: (json['rating'] as num?)?.toDouble() ?? 4.9,
  phone: json['phone'] as String,
  tools: json['tools'] as String? ?? 'Furgão equipado',
  lat: (json['lat'] as num?)?.toDouble() ?? -23.5610,
  lng: (json['lng'] as num?)?.toDouble() ?? -46.6550,
);

Map<String, dynamic> _$WasherToJson(_Washer instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'photoUrl': instance.photoUrl,
  'rating': instance.rating,
  'phone': instance.phone,
  'tools': instance.tools,
  'lat': instance.lat,
  'lng': instance.lng,
};

_TimeSlot _$TimeSlotFromJson(Map<String, dynamic> json) => _TimeSlot(
  start: DateTime.parse(json['start'] as String),
  available: json['available'] as bool? ?? true,
);

Map<String, dynamic> _$TimeSlotToJson(_TimeSlot instance) => <String, dynamic>{
  'start': instance.start.toIso8601String(),
  'available': instance.available,
};

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  id: json['id'] as String,
  vehicle: Vehicle.fromJson(json['vehicle'] as Map<String, dynamic>),
  service: WashService.fromJson(json['service'] as Map<String, dynamic>),
  addOns:
      (json['addOns'] as List<dynamic>?)
          ?.map((e) => AddOn.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AddOn>[],
  address: Address.fromJson(json['address'] as Map<String, dynamic>),
  scheduledAt: DateTime.parse(json['scheduledAt'] as String),
  price: (json['price'] as num).toDouble(),
  discount: (json['discount'] as num?)?.toDouble() ?? 0.0,
  total: (json['total'] as num).toDouble(),
  earnings: (json['earnings'] as num?)?.toDouble() ?? 0.0,
  currency: json['currency'] as String? ?? 'BRL',
  paymentMethod: $enumDecode(_$PaymentMethodEnumMap, json['paymentMethod']),
  paymentStatus: json['paymentStatus'] as String? ?? 'pending',
  status:
      $enumDecodeNullable(_$OrderStatusEnumMap, json['status']) ??
      OrderStatus.requested,
  washer: json['washer'] == null
      ? null
      : Washer.fromJson(json['washer'] as Map<String, dynamic>),
  createdAt: DateTime.parse(json['createdAt'] as String),
  couponCode: json['couponCode'] as String?,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OrderItem>[],
  kind: json['kind'] as String? ?? 'scheduled',
  respondBy: json['respondBy'] == null
      ? null
      : DateTime.parse(json['respondBy'] as String),
  cancellationReason: json['cancellationReason'] as String?,
  completionCode: json['completionCode'] as String?,
  photos:
      (json['photos'] as List<dynamic>?)
          ?.map((e) => ServicePhoto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ServicePhoto>[],
  completionAttemptsLeft: (json['completionAttemptsLeft'] as num?)?.toInt(),
  completionDispute: json['completionDispute'] == null
      ? null
      : CompletionDispute.fromJson(
          json['completionDispute'] as Map<String, dynamic>,
        ),
  notes: json['notes'] as String?,
  detailServices:
      (json['detailServices'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  hasCoupon: json['hasCoupon'] as bool? ?? false,
  shop: json['shop'] == null
      ? null
      : DetailShopCard.fromJson(json['shop'] as Map<String, dynamic>),
  quoteNotes: json['quoteNotes'] as String?,
  quoteDays: (json['quoteDays'] as num?)?.toInt(),
  returnRequestedAt: json['returnRequestedAt'] == null
      ? null
      : DateTime.parse(json['returnRequestedAt'] as String),
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'id': instance.id,
  'vehicle': instance.vehicle,
  'service': instance.service,
  'addOns': instance.addOns,
  'address': instance.address,
  'scheduledAt': instance.scheduledAt.toIso8601String(),
  'price': instance.price,
  'discount': instance.discount,
  'total': instance.total,
  'earnings': instance.earnings,
  'currency': instance.currency,
  'paymentMethod': _$PaymentMethodEnumMap[instance.paymentMethod]!,
  'paymentStatus': instance.paymentStatus,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'washer': instance.washer,
  'createdAt': instance.createdAt.toIso8601String(),
  'couponCode': instance.couponCode,
  'items': instance.items,
  'kind': instance.kind,
  'respondBy': instance.respondBy?.toIso8601String(),
  'cancellationReason': instance.cancellationReason,
  'completionCode': instance.completionCode,
  'photos': instance.photos,
  'completionAttemptsLeft': instance.completionAttemptsLeft,
  'completionDispute': instance.completionDispute,
  'notes': instance.notes,
  'detailServices': instance.detailServices,
  'hasCoupon': instance.hasCoupon,
  'shop': instance.shop,
  'quoteNotes': instance.quoteNotes,
  'quoteDays': instance.quoteDays,
  'returnRequestedAt': instance.returnRequestedAt?.toIso8601String(),
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.pix: 'pix',
  PaymentMethod.creditCard: 'creditCard',
  PaymentMethod.cash: 'cash',
};

const _$OrderStatusEnumMap = {
  OrderStatus.requested: 'requested',
  OrderStatus.accepted: 'accepted',
  OrderStatus.onTheWay: 'onTheWay',
  OrderStatus.arrived: 'arrived',
  OrderStatus.washing: 'washing',
  OrderStatus.completed: 'completed',
  OrderStatus.cancelled: 'cancelled',
  OrderStatus.expired: 'expired',
  OrderStatus.quoteRequested: 'quoteRequested',
  OrderStatus.quoted: 'quoted',
  OrderStatus.pickingUp: 'pickingUp',
  OrderStatus.atShop: 'atShop',
  OrderStatus.delivering: 'delivering',
};

_DetailShopCard _$DetailShopCardFromJson(Map<String, dynamic> json) =>
    _DetailShopCard(
      id: json['id'] as String,
      brandName: json['brandName'] as String,
      district: json['district'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
      distanceKm: (json['distanceKm'] as num?)?.toDouble(),
      services:
          (json['services'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$DetailShopCardToJson(_DetailShopCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brandName': instance.brandName,
      'district': instance.district,
      'city': instance.city,
      'state': instance.state,
      'distanceKm': instance.distanceKm,
      'services': instance.services,
    };

_OrderItem _$OrderItemFromJson(Map<String, dynamic> json) => _OrderItem(
  id: json['id'] as String,
  vehicle: Vehicle.fromJson(json['vehicle'] as Map<String, dynamic>),
  service: WashService.fromJson(json['service'] as Map<String, dynamic>),
  addOns:
      (json['addOns'] as List<dynamic>?)
          ?.map((e) => AddOn.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <AddOn>[],
  price: (json['price'] as num).toDouble(),
);

Map<String, dynamic> _$OrderItemToJson(_OrderItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicle': instance.vehicle,
      'service': instance.service,
      'addOns': instance.addOns,
      'price': instance.price,
    };

_ServicePhoto _$ServicePhotoFromJson(Map<String, dynamic> json) =>
    _ServicePhoto(
      id: json['id'] as String,
      stage: json['stage'] as String,
      url: json['url'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      orderItemId: json['orderItemId'] as String?,
    );

Map<String, dynamic> _$ServicePhotoToJson(_ServicePhoto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stage': instance.stage,
      'url': instance.url,
      'createdAt': instance.createdAt.toIso8601String(),
      'orderItemId': instance.orderItemId,
    };

_CompletionDispute _$CompletionDisputeFromJson(Map<String, dynamic> json) =>
    _CompletionDispute(
      id: json['id'] as String,
      status: json['status'] as String,
      reason: json['reason'] as String? ?? '',
      reviewNote: json['reviewNote'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      photos:
          (json['photos'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$CompletionDisputeToJson(_CompletionDispute instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'reason': instance.reason,
      'reviewNote': instance.reviewNote,
      'createdAt': instance.createdAt.toIso8601String(),
      'photos': instance.photos,
    };

_Review _$ReviewFromJson(Map<String, dynamic> json) => _Review(
  orderId: json['orderId'] as String,
  rating: (json['rating'] as num).toInt(),
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  comment: json['comment'] as String?,
);

Map<String, dynamic> _$ReviewToJson(_Review instance) => <String, dynamic>{
  'orderId': instance.orderId,
  'rating': instance.rating,
  'tags': instance.tags,
  'comment': instance.comment,
};
