// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'order.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Washer {

 String get id; String get name; String? get photoUrl; double get rating; String get phone; String get tools; double get lat; double get lng;
/// Create a copy of Washer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WasherCopyWith<Washer> get copyWith => _$WasherCopyWithImpl<Washer>(this as Washer, _$identity);

  /// Serializes this Washer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Washer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Washer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.photoUrl, _this.photoUrl) || other.photoUrl == _this.photoUrl)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&(identical(other.phone, _this.phone) || other.phone == _this.phone)&&(identical(other.tools, _this.tools) || other.tools == _this.tools)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lng, _this.lng) || other.lng == _this.lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Washer;
  return Object.hash(runtimeType,_this.id,_this.name,_this.photoUrl,_this.rating,_this.phone,_this.tools,_this.lat,_this.lng);
}

@override
String toString() {
  final _this = this as Washer;
  return 'Washer(id: ${_this.id}, name: ${_this.name}, photoUrl: ${_this.photoUrl}, rating: ${_this.rating}, phone: ${_this.phone}, tools: ${_this.tools}, lat: ${_this.lat}, lng: ${_this.lng})';
}


}

/// @nodoc
abstract mixin class $WasherCopyWith<$Res>  {
  factory $WasherCopyWith(Washer value, $Res Function(Washer) _then) = _$WasherCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? photoUrl, double rating, String phone, String tools, double lat, double lng
});




}
/// @nodoc
class _$WasherCopyWithImpl<$Res>
    implements $WasherCopyWith<$Res> {
  _$WasherCopyWithImpl(this._self, this._then);

  final Washer _self;
  final $Res Function(Washer) _then;

/// Create a copy of Washer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? photoUrl = freezed,Object? rating = null,Object? phone = null,Object? tools = null,Object? lat = null,Object? lng = null,}) {
  return _then(Washer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,tools: null == tools ? _self.tools : tools // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Washer].
extension WasherPatterns on Washer {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Washer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Washer() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Washer value)  $default,){
final _that = this;
switch (_that) {
case _Washer():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Washer value)?  $default,){
final _that = this;
switch (_that) {
case _Washer() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? photoUrl,  double rating,  String phone,  String tools,  double lat,  double lng)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Washer() when $default != null:
return $default(_that.id,_that.name,_that.photoUrl,_that.rating,_that.phone,_that.tools,_that.lat,_that.lng);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? photoUrl,  double rating,  String phone,  String tools,  double lat,  double lng)  $default,) {final _that = this;
switch (_that) {
case _Washer():
return $default(_that.id,_that.name,_that.photoUrl,_that.rating,_that.phone,_that.tools,_that.lat,_that.lng);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? photoUrl,  double rating,  String phone,  String tools,  double lat,  double lng)?  $default,) {final _that = this;
switch (_that) {
case _Washer() when $default != null:
return $default(_that.id,_that.name,_that.photoUrl,_that.rating,_that.phone,_that.tools,_that.lat,_that.lng);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Washer implements Washer {
  const _Washer({required this.id, required this.name, this.photoUrl, this.rating = 4.9, required this.phone, this.tools = 'Furgão equipado', this.lat = -23.5610, this.lng = -46.6550});
  factory _Washer.fromJson(Map<String, dynamic> json) => _$WasherFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? photoUrl;
@override@JsonKey() final  double rating;
@override final  String phone;
@override@JsonKey() final  String tools;
@override@JsonKey() final  double lat;
@override@JsonKey() final  double lng;

/// Create a copy of Washer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WasherCopyWith<_Washer> get copyWith => __$WasherCopyWithImpl<_Washer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WasherToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Washer&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.rating, rating) || other.rating == rating)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.tools, tools) || other.tools == tools)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,photoUrl,rating,phone,tools,lat,lng);
}

@override
String toString() {
    return 'Washer(id: $id, name: $name, photoUrl: $photoUrl, rating: $rating, phone: $phone, tools: $tools, lat: $lat, lng: $lng)';
}


}

/// @nodoc
abstract mixin class _$WasherCopyWith<$Res> implements $WasherCopyWith<$Res> {
  factory _$WasherCopyWith(_Washer value, $Res Function(_Washer) _then) = __$WasherCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? photoUrl, double rating, String phone, String tools, double lat, double lng
});




}
/// @nodoc
class __$WasherCopyWithImpl<$Res>
    implements _$WasherCopyWith<$Res> {
  __$WasherCopyWithImpl(this._self, this._then);

  final _Washer _self;
  final $Res Function(_Washer) _then;

/// Create a copy of Washer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? photoUrl = freezed,Object? rating = null,Object? phone = null,Object? tools = null,Object? lat = null,Object? lng = null,}) {
  return _then(_Washer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as double,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,tools: null == tools ? _self.tools : tools // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$TimeSlot {

 DateTime get start; bool get available;
/// Create a copy of TimeSlot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TimeSlotCopyWith<TimeSlot> get copyWith => _$TimeSlotCopyWithImpl<TimeSlot>(this as TimeSlot, _$identity);

  /// Serializes this TimeSlot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TimeSlot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeSlot&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.available, _this.available) || other.available == _this.available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TimeSlot;
  return Object.hash(runtimeType,_this.start,_this.available);
}

@override
String toString() {
  final _this = this as TimeSlot;
  return 'TimeSlot(start: ${_this.start}, available: ${_this.available})';
}


}

/// @nodoc
abstract mixin class $TimeSlotCopyWith<$Res>  {
  factory $TimeSlotCopyWith(TimeSlot value, $Res Function(TimeSlot) _then) = _$TimeSlotCopyWithImpl;
@useResult
$Res call({
 DateTime start, bool available
});




}
/// @nodoc
class _$TimeSlotCopyWithImpl<$Res>
    implements $TimeSlotCopyWith<$Res> {
  _$TimeSlotCopyWithImpl(this._self, this._then);

  final TimeSlot _self;
  final $Res Function(TimeSlot) _then;

/// Create a copy of TimeSlot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? available = null,}) {
  return _then(TimeSlot(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TimeSlot].
extension TimeSlotPatterns on TimeSlot {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TimeSlot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TimeSlot() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TimeSlot value)  $default,){
final _that = this;
switch (_that) {
case _TimeSlot():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TimeSlot value)?  $default,){
final _that = this;
switch (_that) {
case _TimeSlot() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime start,  bool available)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TimeSlot() when $default != null:
return $default(_that.start,_that.available);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime start,  bool available)  $default,) {final _that = this;
switch (_that) {
case _TimeSlot():
return $default(_that.start,_that.available);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime start,  bool available)?  $default,) {final _that = this;
switch (_that) {
case _TimeSlot() when $default != null:
return $default(_that.start,_that.available);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TimeSlot implements TimeSlot {
  const _TimeSlot({required this.start, this.available = true});
  factory _TimeSlot.fromJson(Map<String, dynamic> json) => _$TimeSlotFromJson(json);

@override final  DateTime start;
@override@JsonKey() final  bool available;

/// Create a copy of TimeSlot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TimeSlotCopyWith<_TimeSlot> get copyWith => __$TimeSlotCopyWithImpl<_TimeSlot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TimeSlotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TimeSlot&&(identical(other.start, start) || other.start == start)&&(identical(other.available, available) || other.available == available));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,start,available);
}

@override
String toString() {
    return 'TimeSlot(start: $start, available: $available)';
}


}

/// @nodoc
abstract mixin class _$TimeSlotCopyWith<$Res> implements $TimeSlotCopyWith<$Res> {
  factory _$TimeSlotCopyWith(_TimeSlot value, $Res Function(_TimeSlot) _then) = __$TimeSlotCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, bool available
});




}
/// @nodoc
class __$TimeSlotCopyWithImpl<$Res>
    implements _$TimeSlotCopyWith<$Res> {
  __$TimeSlotCopyWithImpl(this._self, this._then);

  final _TimeSlot _self;
  final $Res Function(_TimeSlot) _then;

/// Create a copy of TimeSlot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? available = null,}) {
  return _then(_TimeSlot(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Order {

 String get id; Vehicle get vehicle; WashService get service; List<AddOn> get addOns; Address get address; DateTime get scheduledAt; double get price; double get discount; double get total;/// Washer only: their share. Prices above come as zero for Washers.
 double get earnings;/// Of every price of the order; fixed when it was placed.
 String get currency; PaymentMethod get paymentMethod; String get paymentStatus; OrderStatus get status; Washer? get washer; DateTime get createdAt; String? get couponCode;/// Every car of the order; vehicle/service above repeat the first one.
 List<OrderItem> get items;/// `scheduled` or `on_demand`.
 String get kind;/// While requested: when the order expires if no Washer accepts it.
 DateTime? get respondBy; String? get cancellationReason;/// Customer only, while washing: the code the Washer needs to finish.
 String? get completionCode;/// Before (customer) and after (Washer) evidence photos.
 List<ServicePhoto> get photos;/// Washer only, while washing. 0 = code locked, support review only.
 int? get completionAttemptsLeft; CompletionDispute? get completionDispute;/// What the customer asked for (detail: the work they want).
 String? get notes;/// Detail: the shop's options the customer picked.
 List<String> get detailServices;/// Washer only: the customer's coupon lowers their share.
 bool get hasCoupon;/// Detail orders: the shop and its quote (valid until respondBy while quoted).
 DetailShopCard? get shop; String? get quoteNotes;/// Days until the car is back.
 int? get quoteDays;/// The customer asked for the car back before the work was done.
 DateTime? get returnRequestedAt;
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderCopyWith<Order> get copyWith => _$OrderCopyWithImpl<Order>(this as Order, _$identity);

  /// Serializes this Order to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Order;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Order&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle)&&(identical(other.service, _this.service) || other.service == _this.service)&&const DeepCollectionEquality().equals(other.addOns, _this.addOns)&&(identical(other.address, _this.address) || other.address == _this.address)&&(identical(other.scheduledAt, _this.scheduledAt) || other.scheduledAt == _this.scheduledAt)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.discount, _this.discount) || other.discount == _this.discount)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.earnings, _this.earnings) || other.earnings == _this.earnings)&&(identical(other.currency, _this.currency) || other.currency == _this.currency)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.paymentStatus, _this.paymentStatus) || other.paymentStatus == _this.paymentStatus)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.washer, _this.washer) || other.washer == _this.washer)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.respondBy, _this.respondBy) || other.respondBy == _this.respondBy)&&(identical(other.cancellationReason, _this.cancellationReason) || other.cancellationReason == _this.cancellationReason)&&(identical(other.completionCode, _this.completionCode) || other.completionCode == _this.completionCode)&&const DeepCollectionEquality().equals(other.photos, _this.photos)&&(identical(other.completionAttemptsLeft, _this.completionAttemptsLeft) || other.completionAttemptsLeft == _this.completionAttemptsLeft)&&(identical(other.completionDispute, _this.completionDispute) || other.completionDispute == _this.completionDispute)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.detailServices, _this.detailServices)&&(identical(other.hasCoupon, _this.hasCoupon) || other.hasCoupon == _this.hasCoupon)&&(identical(other.shop, _this.shop) || other.shop == _this.shop)&&(identical(other.quoteNotes, _this.quoteNotes) || other.quoteNotes == _this.quoteNotes)&&(identical(other.quoteDays, _this.quoteDays) || other.quoteDays == _this.quoteDays)&&(identical(other.returnRequestedAt, _this.returnRequestedAt) || other.returnRequestedAt == _this.returnRequestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Order;
  return Object.hashAll([runtimeType,_this.id,_this.vehicle,_this.service,const DeepCollectionEquality().hash(_this.addOns),_this.address,_this.scheduledAt,_this.price,_this.discount,_this.total,_this.earnings,_this.currency,_this.paymentMethod,_this.paymentStatus,_this.status,_this.washer,_this.createdAt,_this.couponCode,const DeepCollectionEquality().hash(_this.items),_this.kind,_this.respondBy,_this.cancellationReason,_this.completionCode,const DeepCollectionEquality().hash(_this.photos),_this.completionAttemptsLeft,_this.completionDispute,_this.notes,const DeepCollectionEquality().hash(_this.detailServices),_this.hasCoupon,_this.shop,_this.quoteNotes,_this.quoteDays,_this.returnRequestedAt]);
}

@override
String toString() {
  final _this = this as Order;
  return 'Order(id: ${_this.id}, vehicle: ${_this.vehicle}, service: ${_this.service}, addOns: ${_this.addOns}, address: ${_this.address}, scheduledAt: ${_this.scheduledAt}, price: ${_this.price}, discount: ${_this.discount}, total: ${_this.total}, earnings: ${_this.earnings}, currency: ${_this.currency}, paymentMethod: ${_this.paymentMethod}, paymentStatus: ${_this.paymentStatus}, status: ${_this.status}, washer: ${_this.washer}, createdAt: ${_this.createdAt}, couponCode: ${_this.couponCode}, items: ${_this.items}, kind: ${_this.kind}, respondBy: ${_this.respondBy}, cancellationReason: ${_this.cancellationReason}, completionCode: ${_this.completionCode}, photos: ${_this.photos}, completionAttemptsLeft: ${_this.completionAttemptsLeft}, completionDispute: ${_this.completionDispute}, notes: ${_this.notes}, detailServices: ${_this.detailServices}, hasCoupon: ${_this.hasCoupon}, shop: ${_this.shop}, quoteNotes: ${_this.quoteNotes}, quoteDays: ${_this.quoteDays}, returnRequestedAt: ${_this.returnRequestedAt})';
}


}

/// @nodoc
abstract mixin class $OrderCopyWith<$Res>  {
  factory $OrderCopyWith(Order value, $Res Function(Order) _then) = _$OrderCopyWithImpl;
@useResult
$Res call({
 String id, Vehicle vehicle, WashService service, List<AddOn> addOns, Address address, DateTime scheduledAt, double price, double discount, double total, double earnings, String currency, PaymentMethod paymentMethod, String paymentStatus, OrderStatus status, Washer? washer, DateTime createdAt, String? couponCode, List<OrderItem> items, String kind, DateTime? respondBy, String? cancellationReason, String? completionCode, List<ServicePhoto> photos, int? completionAttemptsLeft, CompletionDispute? completionDispute, String? notes, List<String> detailServices, bool hasCoupon, DetailShopCard? shop, String? quoteNotes, int? quoteDays, DateTime? returnRequestedAt
});


$VehicleCopyWith<$Res> get vehicle;$WashServiceCopyWith<$Res> get service;$AddressCopyWith<$Res> get address;$WasherCopyWith<$Res>? get washer;$CompletionDisputeCopyWith<$Res>? get completionDispute;$DetailShopCardCopyWith<$Res>? get shop;

}
/// @nodoc
class _$OrderCopyWithImpl<$Res>
    implements $OrderCopyWith<$Res> {
  _$OrderCopyWithImpl(this._self, this._then);

  final Order _self;
  final $Res Function(Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? vehicle = null,Object? service = null,Object? addOns = null,Object? address = null,Object? scheduledAt = null,Object? price = null,Object? discount = null,Object? total = null,Object? earnings = null,Object? currency = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? status = null,Object? washer = freezed,Object? createdAt = null,Object? couponCode = freezed,Object? items = null,Object? kind = null,Object? respondBy = freezed,Object? cancellationReason = freezed,Object? completionCode = freezed,Object? photos = null,Object? completionAttemptsLeft = freezed,Object? completionDispute = freezed,Object? notes = freezed,Object? detailServices = null,Object? hasCoupon = null,Object? shop = freezed,Object? quoteNotes = freezed,Object? quoteDays = freezed,Object? returnRequestedAt = freezed,}) {
  return _then(Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vehicle: null == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as WashService,addOns: null == addOns ? _self.addOns : addOns // ignore: cast_nullable_to_non_nullable
as List<AddOn>,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,earnings: null == earnings ? _self.earnings : earnings // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,washer: freezed == washer ? _self.washer : washer // ignore: cast_nullable_to_non_nullable
as Washer?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,respondBy: freezed == respondBy ? _self.respondBy : respondBy // ignore: cast_nullable_to_non_nullable
as DateTime?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,completionCode: freezed == completionCode ? _self.completionCode : completionCode // ignore: cast_nullable_to_non_nullable
as String?,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<ServicePhoto>,completionAttemptsLeft: freezed == completionAttemptsLeft ? _self.completionAttemptsLeft : completionAttemptsLeft // ignore: cast_nullable_to_non_nullable
as int?,completionDispute: freezed == completionDispute ? _self.completionDispute : completionDispute // ignore: cast_nullable_to_non_nullable
as CompletionDispute?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,detailServices: null == detailServices ? _self.detailServices : detailServices // ignore: cast_nullable_to_non_nullable
as List<String>,hasCoupon: null == hasCoupon ? _self.hasCoupon : hasCoupon // ignore: cast_nullable_to_non_nullable
as bool,shop: freezed == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as DetailShopCard?,quoteNotes: freezed == quoteNotes ? _self.quoteNotes : quoteNotes // ignore: cast_nullable_to_non_nullable
as String?,quoteDays: freezed == quoteDays ? _self.quoteDays : quoteDays // ignore: cast_nullable_to_non_nullable
as int?,returnRequestedAt: freezed == returnRequestedAt ? _self.returnRequestedAt : returnRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleCopyWith<$Res> get vehicle {
  
  return $VehicleCopyWith<$Res>(_self.vehicle, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WashServiceCopyWith<$Res> get service {
  
  return $WashServiceCopyWith<$Res>(_self.service, (value) {
    return _then(_self.copyWith(service: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WasherCopyWith<$Res>? get washer {
    if (_self.washer == null) {
    return null;
  }

  return $WasherCopyWith<$Res>(_self.washer!, (value) {
    return _then(_self.copyWith(washer: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompletionDisputeCopyWith<$Res>? get completionDispute {
    if (_self.completionDispute == null) {
    return null;
  }

  return $CompletionDisputeCopyWith<$Res>(_self.completionDispute!, (value) {
    return _then(_self.copyWith(completionDispute: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetailShopCardCopyWith<$Res>? get shop {
    if (_self.shop == null) {
    return null;
  }

  return $DetailShopCardCopyWith<$Res>(_self.shop!, (value) {
    return _then(_self.copyWith(shop: value));
  });
}
}


/// Adds pattern-matching-related methods to [Order].
extension OrderPatterns on Order {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Order value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Order value)  $default,){
final _that = this;
switch (_that) {
case _Order():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Order value)?  $default,){
final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Vehicle vehicle,  WashService service,  List<AddOn> addOns,  Address address,  DateTime scheduledAt,  double price,  double discount,  double total,  double earnings,  String currency,  PaymentMethod paymentMethod,  String paymentStatus,  OrderStatus status,  Washer? washer,  DateTime createdAt,  String? couponCode,  List<OrderItem> items,  String kind,  DateTime? respondBy,  String? cancellationReason,  String? completionCode,  List<ServicePhoto> photos,  int? completionAttemptsLeft,  CompletionDispute? completionDispute,  String? notes,  List<String> detailServices,  bool hasCoupon,  DetailShopCard? shop,  String? quoteNotes,  int? quoteDays,  DateTime? returnRequestedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.vehicle,_that.service,_that.addOns,_that.address,_that.scheduledAt,_that.price,_that.discount,_that.total,_that.earnings,_that.currency,_that.paymentMethod,_that.paymentStatus,_that.status,_that.washer,_that.createdAt,_that.couponCode,_that.items,_that.kind,_that.respondBy,_that.cancellationReason,_that.completionCode,_that.photos,_that.completionAttemptsLeft,_that.completionDispute,_that.notes,_that.detailServices,_that.hasCoupon,_that.shop,_that.quoteNotes,_that.quoteDays,_that.returnRequestedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Vehicle vehicle,  WashService service,  List<AddOn> addOns,  Address address,  DateTime scheduledAt,  double price,  double discount,  double total,  double earnings,  String currency,  PaymentMethod paymentMethod,  String paymentStatus,  OrderStatus status,  Washer? washer,  DateTime createdAt,  String? couponCode,  List<OrderItem> items,  String kind,  DateTime? respondBy,  String? cancellationReason,  String? completionCode,  List<ServicePhoto> photos,  int? completionAttemptsLeft,  CompletionDispute? completionDispute,  String? notes,  List<String> detailServices,  bool hasCoupon,  DetailShopCard? shop,  String? quoteNotes,  int? quoteDays,  DateTime? returnRequestedAt)  $default,) {final _that = this;
switch (_that) {
case _Order():
return $default(_that.id,_that.vehicle,_that.service,_that.addOns,_that.address,_that.scheduledAt,_that.price,_that.discount,_that.total,_that.earnings,_that.currency,_that.paymentMethod,_that.paymentStatus,_that.status,_that.washer,_that.createdAt,_that.couponCode,_that.items,_that.kind,_that.respondBy,_that.cancellationReason,_that.completionCode,_that.photos,_that.completionAttemptsLeft,_that.completionDispute,_that.notes,_that.detailServices,_that.hasCoupon,_that.shop,_that.quoteNotes,_that.quoteDays,_that.returnRequestedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Vehicle vehicle,  WashService service,  List<AddOn> addOns,  Address address,  DateTime scheduledAt,  double price,  double discount,  double total,  double earnings,  String currency,  PaymentMethod paymentMethod,  String paymentStatus,  OrderStatus status,  Washer? washer,  DateTime createdAt,  String? couponCode,  List<OrderItem> items,  String kind,  DateTime? respondBy,  String? cancellationReason,  String? completionCode,  List<ServicePhoto> photos,  int? completionAttemptsLeft,  CompletionDispute? completionDispute,  String? notes,  List<String> detailServices,  bool hasCoupon,  DetailShopCard? shop,  String? quoteNotes,  int? quoteDays,  DateTime? returnRequestedAt)?  $default,) {final _that = this;
switch (_that) {
case _Order() when $default != null:
return $default(_that.id,_that.vehicle,_that.service,_that.addOns,_that.address,_that.scheduledAt,_that.price,_that.discount,_that.total,_that.earnings,_that.currency,_that.paymentMethod,_that.paymentStatus,_that.status,_that.washer,_that.createdAt,_that.couponCode,_that.items,_that.kind,_that.respondBy,_that.cancellationReason,_that.completionCode,_that.photos,_that.completionAttemptsLeft,_that.completionDispute,_that.notes,_that.detailServices,_that.hasCoupon,_that.shop,_that.quoteNotes,_that.quoteDays,_that.returnRequestedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Order implements Order {
  const _Order({required this.id, required this.vehicle, required this.service,  List<AddOn> addOns = const <AddOn>[], required this.address, required this.scheduledAt, required this.price, this.discount = 0.0, required this.total, this.earnings = 0.0, this.currency = 'BRL', required this.paymentMethod, this.paymentStatus = 'pending', this.status = OrderStatus.requested, this.washer, required this.createdAt, this.couponCode,  List<OrderItem> items = const <OrderItem>[], this.kind = 'scheduled', this.respondBy, this.cancellationReason, this.completionCode,  List<ServicePhoto> photos = const <ServicePhoto>[], this.completionAttemptsLeft, this.completionDispute, this.notes,  List<String> detailServices = const <String>[], this.hasCoupon = false, this.shop, this.quoteNotes, this.quoteDays, this.returnRequestedAt}): _addOns = addOns,_items = items,_photos = photos,_detailServices = detailServices;
  factory _Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

@override final  String id;
@override final  Vehicle vehicle;
@override final  WashService service;
 final  List<AddOn> _addOns;
@override@JsonKey() List<AddOn> get addOns {
  if (_addOns is EqualUnmodifiableListView) return _addOns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addOns);
}

@override final  Address address;
@override final  DateTime scheduledAt;
@override final  double price;
@override@JsonKey() final  double discount;
@override final  double total;
/// Washer only: their share. Prices above come as zero for Washers.
@override@JsonKey() final  double earnings;
/// Of every price of the order; fixed when it was placed.
@override@JsonKey() final  String currency;
@override final  PaymentMethod paymentMethod;
@override@JsonKey() final  String paymentStatus;
@override@JsonKey() final  OrderStatus status;
@override final  Washer? washer;
@override final  DateTime createdAt;
@override final  String? couponCode;
/// Every car of the order; vehicle/service above repeat the first one.
 final  List<OrderItem> _items;
/// Every car of the order; vehicle/service above repeat the first one.
@override@JsonKey() List<OrderItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

/// `scheduled` or `on_demand`.
@override@JsonKey() final  String kind;
/// While requested: when the order expires if no Washer accepts it.
@override final  DateTime? respondBy;
@override final  String? cancellationReason;
/// Customer only, while washing: the code the Washer needs to finish.
@override final  String? completionCode;
/// Before (customer) and after (Washer) evidence photos.
 final  List<ServicePhoto> _photos;
/// Before (customer) and after (Washer) evidence photos.
@override@JsonKey() List<ServicePhoto> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}

/// Washer only, while washing. 0 = code locked, support review only.
@override final  int? completionAttemptsLeft;
@override final  CompletionDispute? completionDispute;
/// What the customer asked for (detail: the work they want).
@override final  String? notes;
/// Detail: the shop's options the customer picked.
 final  List<String> _detailServices;
/// Detail: the shop's options the customer picked.
@override@JsonKey() List<String> get detailServices {
  if (_detailServices is EqualUnmodifiableListView) return _detailServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_detailServices);
}

/// Washer only: the customer's coupon lowers their share.
@override@JsonKey() final  bool hasCoupon;
/// Detail orders: the shop and its quote (valid until respondBy while quoted).
@override final  DetailShopCard? shop;
@override final  String? quoteNotes;
/// Days until the car is back.
@override final  int? quoteDays;
/// The customer asked for the car back before the work was done.
@override final  DateTime? returnRequestedAt;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderCopyWith<_Order> get copyWith => __$OrderCopyWithImpl<_Order>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Order&&(identical(other.id, id) || other.id == id)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle)&&(identical(other.service, service) || other.service == service)&&const DeepCollectionEquality().equals(other.addOns, _addOns)&&(identical(other.address, address) || other.address == address)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.discount, discount) || other.discount == discount)&&(identical(other.total, total) || other.total == total)&&(identical(other.earnings, earnings) || other.earnings == earnings)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.paymentStatus, paymentStatus) || other.paymentStatus == paymentStatus)&&(identical(other.status, status) || other.status == status)&&(identical(other.washer, washer) || other.washer == washer)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.respondBy, respondBy) || other.respondBy == respondBy)&&(identical(other.cancellationReason, cancellationReason) || other.cancellationReason == cancellationReason)&&(identical(other.completionCode, completionCode) || other.completionCode == completionCode)&&const DeepCollectionEquality().equals(other.photos, _photos)&&(identical(other.completionAttemptsLeft, completionAttemptsLeft) || other.completionAttemptsLeft == completionAttemptsLeft)&&(identical(other.completionDispute, completionDispute) || other.completionDispute == completionDispute)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.detailServices, _detailServices)&&(identical(other.hasCoupon, hasCoupon) || other.hasCoupon == hasCoupon)&&(identical(other.shop, shop) || other.shop == shop)&&(identical(other.quoteNotes, quoteNotes) || other.quoteNotes == quoteNotes)&&(identical(other.quoteDays, quoteDays) || other.quoteDays == quoteDays)&&(identical(other.returnRequestedAt, returnRequestedAt) || other.returnRequestedAt == returnRequestedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,vehicle,service,const DeepCollectionEquality().hash(_addOns),address,scheduledAt,price,discount,total,earnings,currency,paymentMethod,paymentStatus,status,washer,createdAt,couponCode,const DeepCollectionEquality().hash(_items),kind,respondBy,cancellationReason,completionCode,const DeepCollectionEquality().hash(_photos),completionAttemptsLeft,completionDispute,notes,const DeepCollectionEquality().hash(_detailServices),hasCoupon,shop,quoteNotes,quoteDays,returnRequestedAt]);
}

@override
String toString() {
    return 'Order(id: $id, vehicle: $vehicle, service: $service, addOns: $addOns, address: $address, scheduledAt: $scheduledAt, price: $price, discount: $discount, total: $total, earnings: $earnings, currency: $currency, paymentMethod: $paymentMethod, paymentStatus: $paymentStatus, status: $status, washer: $washer, createdAt: $createdAt, couponCode: $couponCode, items: $items, kind: $kind, respondBy: $respondBy, cancellationReason: $cancellationReason, completionCode: $completionCode, photos: $photos, completionAttemptsLeft: $completionAttemptsLeft, completionDispute: $completionDispute, notes: $notes, detailServices: $detailServices, hasCoupon: $hasCoupon, shop: $shop, quoteNotes: $quoteNotes, quoteDays: $quoteDays, returnRequestedAt: $returnRequestedAt)';
}


}

/// @nodoc
abstract mixin class _$OrderCopyWith<$Res> implements $OrderCopyWith<$Res> {
  factory _$OrderCopyWith(_Order value, $Res Function(_Order) _then) = __$OrderCopyWithImpl;
@override @useResult
$Res call({
 String id, Vehicle vehicle, WashService service, List<AddOn> addOns, Address address, DateTime scheduledAt, double price, double discount, double total, double earnings, String currency, PaymentMethod paymentMethod, String paymentStatus, OrderStatus status, Washer? washer, DateTime createdAt, String? couponCode, List<OrderItem> items, String kind, DateTime? respondBy, String? cancellationReason, String? completionCode, List<ServicePhoto> photos, int? completionAttemptsLeft, CompletionDispute? completionDispute, String? notes, List<String> detailServices, bool hasCoupon, DetailShopCard? shop, String? quoteNotes, int? quoteDays, DateTime? returnRequestedAt
});


@override $VehicleCopyWith<$Res> get vehicle;@override $WashServiceCopyWith<$Res> get service;@override $AddressCopyWith<$Res> get address;@override $WasherCopyWith<$Res>? get washer;@override $CompletionDisputeCopyWith<$Res>? get completionDispute;@override $DetailShopCardCopyWith<$Res>? get shop;

}
/// @nodoc
class __$OrderCopyWithImpl<$Res>
    implements _$OrderCopyWith<$Res> {
  __$OrderCopyWithImpl(this._self, this._then);

  final _Order _self;
  final $Res Function(_Order) _then;

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? vehicle = null,Object? service = null,Object? addOns = null,Object? address = null,Object? scheduledAt = null,Object? price = null,Object? discount = null,Object? total = null,Object? earnings = null,Object? currency = null,Object? paymentMethod = null,Object? paymentStatus = null,Object? status = null,Object? washer = freezed,Object? createdAt = null,Object? couponCode = freezed,Object? items = null,Object? kind = null,Object? respondBy = freezed,Object? cancellationReason = freezed,Object? completionCode = freezed,Object? photos = null,Object? completionAttemptsLeft = freezed,Object? completionDispute = freezed,Object? notes = freezed,Object? detailServices = null,Object? hasCoupon = null,Object? shop = freezed,Object? quoteNotes = freezed,Object? quoteDays = freezed,Object? returnRequestedAt = freezed,}) {
  return _then(_Order(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vehicle: null == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as WashService,addOns: null == addOns ? _self._addOns : addOns // ignore: cast_nullable_to_non_nullable
as List<AddOn>,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as Address,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,discount: null == discount ? _self.discount : discount // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as double,earnings: null == earnings ? _self.earnings : earnings // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,paymentStatus: null == paymentStatus ? _self.paymentStatus : paymentStatus // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as OrderStatus,washer: freezed == washer ? _self.washer : washer // ignore: cast_nullable_to_non_nullable
as Washer?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<OrderItem>,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,respondBy: freezed == respondBy ? _self.respondBy : respondBy // ignore: cast_nullable_to_non_nullable
as DateTime?,cancellationReason: freezed == cancellationReason ? _self.cancellationReason : cancellationReason // ignore: cast_nullable_to_non_nullable
as String?,completionCode: freezed == completionCode ? _self.completionCode : completionCode // ignore: cast_nullable_to_non_nullable
as String?,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<ServicePhoto>,completionAttemptsLeft: freezed == completionAttemptsLeft ? _self.completionAttemptsLeft : completionAttemptsLeft // ignore: cast_nullable_to_non_nullable
as int?,completionDispute: freezed == completionDispute ? _self.completionDispute : completionDispute // ignore: cast_nullable_to_non_nullable
as CompletionDispute?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,detailServices: null == detailServices ? _self._detailServices : detailServices // ignore: cast_nullable_to_non_nullable
as List<String>,hasCoupon: null == hasCoupon ? _self.hasCoupon : hasCoupon // ignore: cast_nullable_to_non_nullable
as bool,shop: freezed == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as DetailShopCard?,quoteNotes: freezed == quoteNotes ? _self.quoteNotes : quoteNotes // ignore: cast_nullable_to_non_nullable
as String?,quoteDays: freezed == quoteDays ? _self.quoteDays : quoteDays // ignore: cast_nullable_to_non_nullable
as int?,returnRequestedAt: freezed == returnRequestedAt ? _self.returnRequestedAt : returnRequestedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleCopyWith<$Res> get vehicle {
  
  return $VehicleCopyWith<$Res>(_self.vehicle, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WashServiceCopyWith<$Res> get service {
  
  return $WashServiceCopyWith<$Res>(_self.service, (value) {
    return _then(_self.copyWith(service: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressCopyWith<$Res> get address {
  
  return $AddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WasherCopyWith<$Res>? get washer {
    if (_self.washer == null) {
    return null;
  }

  return $WasherCopyWith<$Res>(_self.washer!, (value) {
    return _then(_self.copyWith(washer: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CompletionDisputeCopyWith<$Res>? get completionDispute {
    if (_self.completionDispute == null) {
    return null;
  }

  return $CompletionDisputeCopyWith<$Res>(_self.completionDispute!, (value) {
    return _then(_self.copyWith(completionDispute: value));
  });
}/// Create a copy of Order
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetailShopCardCopyWith<$Res>? get shop {
    if (_self.shop == null) {
    return null;
  }

  return $DetailShopCardCopyWith<$Res>(_self.shop!, (value) {
    return _then(_self.copyWith(shop: value));
  });
}
}


/// @nodoc
mixin _$DetailShopCard {

 String get id; String get brandName; String get district; String get city; String get state; double? get distanceKm;/// The shop's options the customer picks from; the shop quotes them.
 List<String> get services;
/// Create a copy of DetailShopCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailShopCardCopyWith<DetailShopCard> get copyWith => _$DetailShopCardCopyWithImpl<DetailShopCard>(this as DetailShopCard, _$identity);

  /// Serializes this DetailShopCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DetailShopCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailShopCard&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.brandName, _this.brandName) || other.brandName == _this.brandName)&&(identical(other.district, _this.district) || other.district == _this.district)&&(identical(other.city, _this.city) || other.city == _this.city)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&const DeepCollectionEquality().equals(other.services, _this.services));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DetailShopCard;
  return Object.hash(runtimeType,_this.id,_this.brandName,_this.district,_this.city,_this.state,_this.distanceKm,const DeepCollectionEquality().hash(_this.services));
}

@override
String toString() {
  final _this = this as DetailShopCard;
  return 'DetailShopCard(id: ${_this.id}, brandName: ${_this.brandName}, district: ${_this.district}, city: ${_this.city}, state: ${_this.state}, distanceKm: ${_this.distanceKm}, services: ${_this.services})';
}


}

/// @nodoc
abstract mixin class $DetailShopCardCopyWith<$Res>  {
  factory $DetailShopCardCopyWith(DetailShopCard value, $Res Function(DetailShopCard) _then) = _$DetailShopCardCopyWithImpl;
@useResult
$Res call({
 String id, String brandName, String district, String city, String state, double? distanceKm, List<String> services
});




}
/// @nodoc
class _$DetailShopCardCopyWithImpl<$Res>
    implements $DetailShopCardCopyWith<$Res> {
  _$DetailShopCardCopyWithImpl(this._self, this._then);

  final DetailShopCard _self;
  final $Res Function(DetailShopCard) _then;

/// Create a copy of DetailShopCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? brandName = null,Object? district = null,Object? city = null,Object? state = null,Object? distanceKm = freezed,Object? services = null,}) {
  return _then(DetailShopCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brandName: null == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,services: null == services ? _self.services : services // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DetailShopCard].
extension DetailShopCardPatterns on DetailShopCard {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetailShopCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetailShopCard() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetailShopCard value)  $default,){
final _that = this;
switch (_that) {
case _DetailShopCard():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetailShopCard value)?  $default,){
final _that = this;
switch (_that) {
case _DetailShopCard() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String brandName,  String district,  String city,  String state,  double? distanceKm,  List<String> services)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetailShopCard() when $default != null:
return $default(_that.id,_that.brandName,_that.district,_that.city,_that.state,_that.distanceKm,_that.services);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String brandName,  String district,  String city,  String state,  double? distanceKm,  List<String> services)  $default,) {final _that = this;
switch (_that) {
case _DetailShopCard():
return $default(_that.id,_that.brandName,_that.district,_that.city,_that.state,_that.distanceKm,_that.services);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String brandName,  String district,  String city,  String state,  double? distanceKm,  List<String> services)?  $default,) {final _that = this;
switch (_that) {
case _DetailShopCard() when $default != null:
return $default(_that.id,_that.brandName,_that.district,_that.city,_that.state,_that.distanceKm,_that.services);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetailShopCard implements DetailShopCard {
  const _DetailShopCard({required this.id, required this.brandName, this.district = '', this.city = '', this.state = '', this.distanceKm,  List<String> services = const <String>[]}): _services = services;
  factory _DetailShopCard.fromJson(Map<String, dynamic> json) => _$DetailShopCardFromJson(json);

@override final  String id;
@override final  String brandName;
@override@JsonKey() final  String district;
@override@JsonKey() final  String city;
@override@JsonKey() final  String state;
@override final  double? distanceKm;
/// The shop's options the customer picks from; the shop quotes them.
 final  List<String> _services;
/// The shop's options the customer picks from; the shop quotes them.
@override@JsonKey() List<String> get services {
  if (_services is EqualUnmodifiableListView) return _services;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_services);
}


/// Create a copy of DetailShopCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetailShopCardCopyWith<_DetailShopCard> get copyWith => __$DetailShopCardCopyWithImpl<_DetailShopCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetailShopCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetailShopCard&&(identical(other.id, id) || other.id == id)&&(identical(other.brandName, brandName) || other.brandName == brandName)&&(identical(other.district, district) || other.district == district)&&(identical(other.city, city) || other.city == city)&&(identical(other.state, state) || other.state == state)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&const DeepCollectionEquality().equals(other.services, _services));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,brandName,district,city,state,distanceKm,const DeepCollectionEquality().hash(_services));
}

@override
String toString() {
    return 'DetailShopCard(id: $id, brandName: $brandName, district: $district, city: $city, state: $state, distanceKm: $distanceKm, services: $services)';
}


}

/// @nodoc
abstract mixin class _$DetailShopCardCopyWith<$Res> implements $DetailShopCardCopyWith<$Res> {
  factory _$DetailShopCardCopyWith(_DetailShopCard value, $Res Function(_DetailShopCard) _then) = __$DetailShopCardCopyWithImpl;
@override @useResult
$Res call({
 String id, String brandName, String district, String city, String state, double? distanceKm, List<String> services
});




}
/// @nodoc
class __$DetailShopCardCopyWithImpl<$Res>
    implements _$DetailShopCardCopyWith<$Res> {
  __$DetailShopCardCopyWithImpl(this._self, this._then);

  final _DetailShopCard _self;
  final $Res Function(_DetailShopCard) _then;

/// Create a copy of DetailShopCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? brandName = null,Object? district = null,Object? city = null,Object? state = null,Object? distanceKm = freezed,Object? services = null,}) {
  return _then(_DetailShopCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,brandName: null == brandName ? _self.brandName : brandName // ignore: cast_nullable_to_non_nullable
as String,district: null == district ? _self.district : district // ignore: cast_nullable_to_non_nullable
as String,city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,services: null == services ? _self._services : services // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$OrderItem {

 String get id; Vehicle get vehicle; WashService get service; List<AddOn> get addOns; double get price;
/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OrderItemCopyWith<OrderItem> get copyWith => _$OrderItemCopyWithImpl<OrderItem>(this as OrderItem, _$identity);

  /// Serializes this OrderItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as OrderItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OrderItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.vehicle, _this.vehicle) || other.vehicle == _this.vehicle)&&(identical(other.service, _this.service) || other.service == _this.service)&&const DeepCollectionEquality().equals(other.addOns, _this.addOns)&&(identical(other.price, _this.price) || other.price == _this.price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as OrderItem;
  return Object.hash(runtimeType,_this.id,_this.vehicle,_this.service,const DeepCollectionEquality().hash(_this.addOns),_this.price);
}

@override
String toString() {
  final _this = this as OrderItem;
  return 'OrderItem(id: ${_this.id}, vehicle: ${_this.vehicle}, service: ${_this.service}, addOns: ${_this.addOns}, price: ${_this.price})';
}


}

/// @nodoc
abstract mixin class $OrderItemCopyWith<$Res>  {
  factory $OrderItemCopyWith(OrderItem value, $Res Function(OrderItem) _then) = _$OrderItemCopyWithImpl;
@useResult
$Res call({
 String id, Vehicle vehicle, WashService service, List<AddOn> addOns, double price
});


$VehicleCopyWith<$Res> get vehicle;$WashServiceCopyWith<$Res> get service;

}
/// @nodoc
class _$OrderItemCopyWithImpl<$Res>
    implements $OrderItemCopyWith<$Res> {
  _$OrderItemCopyWithImpl(this._self, this._then);

  final OrderItem _self;
  final $Res Function(OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? vehicle = null,Object? service = null,Object? addOns = null,Object? price = null,}) {
  return _then(OrderItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vehicle: null == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as WashService,addOns: null == addOns ? _self.addOns : addOns // ignore: cast_nullable_to_non_nullable
as List<AddOn>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleCopyWith<$Res> get vehicle {
  
  return $VehicleCopyWith<$Res>(_self.vehicle, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WashServiceCopyWith<$Res> get service {
  
  return $WashServiceCopyWith<$Res>(_self.service, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}


/// Adds pattern-matching-related methods to [OrderItem].
extension OrderItemPatterns on OrderItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OrderItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OrderItem value)  $default,){
final _that = this;
switch (_that) {
case _OrderItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OrderItem value)?  $default,){
final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Vehicle vehicle,  WashService service,  List<AddOn> addOns,  double price)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.id,_that.vehicle,_that.service,_that.addOns,_that.price);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Vehicle vehicle,  WashService service,  List<AddOn> addOns,  double price)  $default,) {final _that = this;
switch (_that) {
case _OrderItem():
return $default(_that.id,_that.vehicle,_that.service,_that.addOns,_that.price);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Vehicle vehicle,  WashService service,  List<AddOn> addOns,  double price)?  $default,) {final _that = this;
switch (_that) {
case _OrderItem() when $default != null:
return $default(_that.id,_that.vehicle,_that.service,_that.addOns,_that.price);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OrderItem implements OrderItem {
  const _OrderItem({required this.id, required this.vehicle, required this.service,  List<AddOn> addOns = const <AddOn>[], required this.price}): _addOns = addOns;
  factory _OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);

@override final  String id;
@override final  Vehicle vehicle;
@override final  WashService service;
 final  List<AddOn> _addOns;
@override@JsonKey() List<AddOn> get addOns {
  if (_addOns is EqualUnmodifiableListView) return _addOns;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addOns);
}

@override final  double price;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OrderItemCopyWith<_OrderItem> get copyWith => __$OrderItemCopyWithImpl<_OrderItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OrderItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OrderItem&&(identical(other.id, id) || other.id == id)&&(identical(other.vehicle, vehicle) || other.vehicle == vehicle)&&(identical(other.service, service) || other.service == service)&&const DeepCollectionEquality().equals(other.addOns, _addOns)&&(identical(other.price, price) || other.price == price));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,vehicle,service,const DeepCollectionEquality().hash(_addOns),price);
}

@override
String toString() {
    return 'OrderItem(id: $id, vehicle: $vehicle, service: $service, addOns: $addOns, price: $price)';
}


}

/// @nodoc
abstract mixin class _$OrderItemCopyWith<$Res> implements $OrderItemCopyWith<$Res> {
  factory _$OrderItemCopyWith(_OrderItem value, $Res Function(_OrderItem) _then) = __$OrderItemCopyWithImpl;
@override @useResult
$Res call({
 String id, Vehicle vehicle, WashService service, List<AddOn> addOns, double price
});


@override $VehicleCopyWith<$Res> get vehicle;@override $WashServiceCopyWith<$Res> get service;

}
/// @nodoc
class __$OrderItemCopyWithImpl<$Res>
    implements _$OrderItemCopyWith<$Res> {
  __$OrderItemCopyWithImpl(this._self, this._then);

  final _OrderItem _self;
  final $Res Function(_OrderItem) _then;

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? vehicle = null,Object? service = null,Object? addOns = null,Object? price = null,}) {
  return _then(_OrderItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,vehicle: null == vehicle ? _self.vehicle : vehicle // ignore: cast_nullable_to_non_nullable
as Vehicle,service: null == service ? _self.service : service // ignore: cast_nullable_to_non_nullable
as WashService,addOns: null == addOns ? _self._addOns : addOns // ignore: cast_nullable_to_non_nullable
as List<AddOn>,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VehicleCopyWith<$Res> get vehicle {
  
  return $VehicleCopyWith<$Res>(_self.vehicle, (value) {
    return _then(_self.copyWith(vehicle: value));
  });
}/// Create a copy of OrderItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WashServiceCopyWith<$Res> get service {
  
  return $WashServiceCopyWith<$Res>(_self.service, (value) {
    return _then(_self.copyWith(service: value));
  });
}
}


/// @nodoc
mixin _$ServicePhoto {

 String get id;/// `before` or `after`.
 String get stage;/// API path, e.g. `orders/WH-1/photos/:id` (needs the session token).
 String get url; DateTime get createdAt; String? get orderItemId;
/// Create a copy of ServicePhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServicePhotoCopyWith<ServicePhoto> get copyWith => _$ServicePhotoCopyWithImpl<ServicePhoto>(this as ServicePhoto, _$identity);

  /// Serializes this ServicePhoto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServicePhoto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServicePhoto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.orderItemId, _this.orderItemId) || other.orderItemId == _this.orderItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServicePhoto;
  return Object.hash(runtimeType,_this.id,_this.stage,_this.url,_this.createdAt,_this.orderItemId);
}

@override
String toString() {
  final _this = this as ServicePhoto;
  return 'ServicePhoto(id: ${_this.id}, stage: ${_this.stage}, url: ${_this.url}, createdAt: ${_this.createdAt}, orderItemId: ${_this.orderItemId})';
}


}

/// @nodoc
abstract mixin class $ServicePhotoCopyWith<$Res>  {
  factory $ServicePhotoCopyWith(ServicePhoto value, $Res Function(ServicePhoto) _then) = _$ServicePhotoCopyWithImpl;
@useResult
$Res call({
 String id, String stage, String url, DateTime createdAt, String? orderItemId
});




}
/// @nodoc
class _$ServicePhotoCopyWithImpl<$Res>
    implements $ServicePhotoCopyWith<$Res> {
  _$ServicePhotoCopyWithImpl(this._self, this._then);

  final ServicePhoto _self;
  final $Res Function(ServicePhoto) _then;

/// Create a copy of ServicePhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stage = null,Object? url = null,Object? createdAt = null,Object? orderItemId = freezed,}) {
  return _then(ServicePhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,orderItemId: freezed == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServicePhoto].
extension ServicePhotoPatterns on ServicePhoto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServicePhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServicePhoto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServicePhoto value)  $default,){
final _that = this;
switch (_that) {
case _ServicePhoto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServicePhoto value)?  $default,){
final _that = this;
switch (_that) {
case _ServicePhoto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String stage,  String url,  DateTime createdAt,  String? orderItemId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServicePhoto() when $default != null:
return $default(_that.id,_that.stage,_that.url,_that.createdAt,_that.orderItemId);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String stage,  String url,  DateTime createdAt,  String? orderItemId)  $default,) {final _that = this;
switch (_that) {
case _ServicePhoto():
return $default(_that.id,_that.stage,_that.url,_that.createdAt,_that.orderItemId);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String stage,  String url,  DateTime createdAt,  String? orderItemId)?  $default,) {final _that = this;
switch (_that) {
case _ServicePhoto() when $default != null:
return $default(_that.id,_that.stage,_that.url,_that.createdAt,_that.orderItemId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServicePhoto implements ServicePhoto {
  const _ServicePhoto({required this.id, required this.stage, required this.url, required this.createdAt, this.orderItemId});
  factory _ServicePhoto.fromJson(Map<String, dynamic> json) => _$ServicePhotoFromJson(json);

@override final  String id;
/// `before` or `after`.
@override final  String stage;
/// API path, e.g. `orders/WH-1/photos/:id` (needs the session token).
@override final  String url;
@override final  DateTime createdAt;
@override final  String? orderItemId;

/// Create a copy of ServicePhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServicePhotoCopyWith<_ServicePhoto> get copyWith => __$ServicePhotoCopyWithImpl<_ServicePhoto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServicePhotoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServicePhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.url, url) || other.url == url)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.orderItemId, orderItemId) || other.orderItemId == orderItemId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,stage,url,createdAt,orderItemId);
}

@override
String toString() {
    return 'ServicePhoto(id: $id, stage: $stage, url: $url, createdAt: $createdAt, orderItemId: $orderItemId)';
}


}

/// @nodoc
abstract mixin class _$ServicePhotoCopyWith<$Res> implements $ServicePhotoCopyWith<$Res> {
  factory _$ServicePhotoCopyWith(_ServicePhoto value, $Res Function(_ServicePhoto) _then) = __$ServicePhotoCopyWithImpl;
@override @useResult
$Res call({
 String id, String stage, String url, DateTime createdAt, String? orderItemId
});




}
/// @nodoc
class __$ServicePhotoCopyWithImpl<$Res>
    implements _$ServicePhotoCopyWith<$Res> {
  __$ServicePhotoCopyWithImpl(this._self, this._then);

  final _ServicePhoto _self;
  final $Res Function(_ServicePhoto) _then;

/// Create a copy of ServicePhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stage = null,Object? url = null,Object? createdAt = null,Object? orderItemId = freezed,}) {
  return _then(_ServicePhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,orderItemId: freezed == orderItemId ? _self.orderItemId : orderItemId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CompletionDispute {

 String get id;/// pending, approved, rejected or closed.
 String get status; String get reason; String? get reviewNote; DateTime get createdAt;/// API paths, like ServicePhoto.url.
 List<String> get photos;
/// Create a copy of CompletionDispute
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompletionDisputeCopyWith<CompletionDispute> get copyWith => _$CompletionDisputeCopyWithImpl<CompletionDispute>(this as CompletionDispute, _$identity);

  /// Serializes this CompletionDispute to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CompletionDispute;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompletionDispute&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.reviewNote, _this.reviewNote) || other.reviewNote == _this.reviewNote)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&const DeepCollectionEquality().equals(other.photos, _this.photos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CompletionDispute;
  return Object.hash(runtimeType,_this.id,_this.status,_this.reason,_this.reviewNote,_this.createdAt,const DeepCollectionEquality().hash(_this.photos));
}

@override
String toString() {
  final _this = this as CompletionDispute;
  return 'CompletionDispute(id: ${_this.id}, status: ${_this.status}, reason: ${_this.reason}, reviewNote: ${_this.reviewNote}, createdAt: ${_this.createdAt}, photos: ${_this.photos})';
}


}

/// @nodoc
abstract mixin class $CompletionDisputeCopyWith<$Res>  {
  factory $CompletionDisputeCopyWith(CompletionDispute value, $Res Function(CompletionDispute) _then) = _$CompletionDisputeCopyWithImpl;
@useResult
$Res call({
 String id, String status, String reason, String? reviewNote, DateTime createdAt, List<String> photos
});




}
/// @nodoc
class _$CompletionDisputeCopyWithImpl<$Res>
    implements $CompletionDisputeCopyWith<$Res> {
  _$CompletionDisputeCopyWithImpl(this._self, this._then);

  final CompletionDispute _self;
  final $Res Function(CompletionDispute) _then;

/// Create a copy of CompletionDispute
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? reason = null,Object? reviewNote = freezed,Object? createdAt = null,Object? photos = null,}) {
  return _then(CompletionDispute(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,photos: null == photos ? _self.photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CompletionDispute].
extension CompletionDisputePatterns on CompletionDispute {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompletionDispute value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompletionDispute() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompletionDispute value)  $default,){
final _that = this;
switch (_that) {
case _CompletionDispute():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompletionDispute value)?  $default,){
final _that = this;
switch (_that) {
case _CompletionDispute() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String status,  String reason,  String? reviewNote,  DateTime createdAt,  List<String> photos)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompletionDispute() when $default != null:
return $default(_that.id,_that.status,_that.reason,_that.reviewNote,_that.createdAt,_that.photos);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String status,  String reason,  String? reviewNote,  DateTime createdAt,  List<String> photos)  $default,) {final _that = this;
switch (_that) {
case _CompletionDispute():
return $default(_that.id,_that.status,_that.reason,_that.reviewNote,_that.createdAt,_that.photos);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String status,  String reason,  String? reviewNote,  DateTime createdAt,  List<String> photos)?  $default,) {final _that = this;
switch (_that) {
case _CompletionDispute() when $default != null:
return $default(_that.id,_that.status,_that.reason,_that.reviewNote,_that.createdAt,_that.photos);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CompletionDispute implements CompletionDispute {
  const _CompletionDispute({required this.id, required this.status, this.reason = '', this.reviewNote, required this.createdAt,  List<String> photos = const <String>[]}): _photos = photos;
  factory _CompletionDispute.fromJson(Map<String, dynamic> json) => _$CompletionDisputeFromJson(json);

@override final  String id;
/// pending, approved, rejected or closed.
@override final  String status;
@override@JsonKey() final  String reason;
@override final  String? reviewNote;
@override final  DateTime createdAt;
/// API paths, like ServicePhoto.url.
 final  List<String> _photos;
/// API paths, like ServicePhoto.url.
@override@JsonKey() List<String> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}


/// Create a copy of CompletionDispute
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompletionDisputeCopyWith<_CompletionDispute> get copyWith => __$CompletionDisputeCopyWithImpl<_CompletionDispute>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompletionDisputeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompletionDispute&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.reviewNote, reviewNote) || other.reviewNote == reviewNote)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&const DeepCollectionEquality().equals(other.photos, _photos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,status,reason,reviewNote,createdAt,const DeepCollectionEquality().hash(_photos));
}

@override
String toString() {
    return 'CompletionDispute(id: $id, status: $status, reason: $reason, reviewNote: $reviewNote, createdAt: $createdAt, photos: $photos)';
}


}

/// @nodoc
abstract mixin class _$CompletionDisputeCopyWith<$Res> implements $CompletionDisputeCopyWith<$Res> {
  factory _$CompletionDisputeCopyWith(_CompletionDispute value, $Res Function(_CompletionDispute) _then) = __$CompletionDisputeCopyWithImpl;
@override @useResult
$Res call({
 String id, String status, String reason, String? reviewNote, DateTime createdAt, List<String> photos
});




}
/// @nodoc
class __$CompletionDisputeCopyWithImpl<$Res>
    implements _$CompletionDisputeCopyWith<$Res> {
  __$CompletionDisputeCopyWithImpl(this._self, this._then);

  final _CompletionDispute _self;
  final $Res Function(_CompletionDispute) _then;

/// Create a copy of CompletionDispute
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? reason = null,Object? reviewNote = freezed,Object? createdAt = null,Object? photos = null,}) {
  return _then(_CompletionDispute(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,reviewNote: freezed == reviewNote ? _self.reviewNote : reviewNote // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}


/// @nodoc
mixin _$Review {

 String get orderId; int get rating; List<String> get tags; String? get comment;
/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewCopyWith<Review> get copyWith => _$ReviewCopyWithImpl<Review>(this as Review, _$identity);

  /// Serializes this Review to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Review;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Review&&(identical(other.orderId, _this.orderId) || other.orderId == _this.orderId)&&(identical(other.rating, _this.rating) || other.rating == _this.rating)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.comment, _this.comment) || other.comment == _this.comment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Review;
  return Object.hash(runtimeType,_this.orderId,_this.rating,const DeepCollectionEquality().hash(_this.tags),_this.comment);
}

@override
String toString() {
  final _this = this as Review;
  return 'Review(orderId: ${_this.orderId}, rating: ${_this.rating}, tags: ${_this.tags}, comment: ${_this.comment})';
}


}

/// @nodoc
abstract mixin class $ReviewCopyWith<$Res>  {
  factory $ReviewCopyWith(Review value, $Res Function(Review) _then) = _$ReviewCopyWithImpl;
@useResult
$Res call({
 String orderId, int rating, List<String> tags, String? comment
});




}
/// @nodoc
class _$ReviewCopyWithImpl<$Res>
    implements $ReviewCopyWith<$Res> {
  _$ReviewCopyWithImpl(this._self, this._then);

  final Review _self;
  final $Res Function(Review) _then;

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? rating = null,Object? tags = null,Object? comment = freezed,}) {
  return _then(Review(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Review].
extension ReviewPatterns on Review {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Review value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Review() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Review value)  $default,){
final _that = this;
switch (_that) {
case _Review():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Review value)?  $default,){
final _that = this;
switch (_that) {
case _Review() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String orderId,  int rating,  List<String> tags,  String? comment)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Review() when $default != null:
return $default(_that.orderId,_that.rating,_that.tags,_that.comment);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String orderId,  int rating,  List<String> tags,  String? comment)  $default,) {final _that = this;
switch (_that) {
case _Review():
return $default(_that.orderId,_that.rating,_that.tags,_that.comment);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String orderId,  int rating,  List<String> tags,  String? comment)?  $default,) {final _that = this;
switch (_that) {
case _Review() when $default != null:
return $default(_that.orderId,_that.rating,_that.tags,_that.comment);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Review implements Review {
  const _Review({required this.orderId, required this.rating,  List<String> tags = const <String>[], this.comment}): _tags = tags;
  factory _Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);

@override final  String orderId;
@override final  int rating;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  String? comment;

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewCopyWith<_Review> get copyWith => __$ReviewCopyWithImpl<_Review>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReviewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Review&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.rating, rating) || other.rating == rating)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.comment, comment) || other.comment == comment));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,orderId,rating,const DeepCollectionEquality().hash(_tags),comment);
}

@override
String toString() {
    return 'Review(orderId: $orderId, rating: $rating, tags: $tags, comment: $comment)';
}


}

/// @nodoc
abstract mixin class _$ReviewCopyWith<$Res> implements $ReviewCopyWith<$Res> {
  factory _$ReviewCopyWith(_Review value, $Res Function(_Review) _then) = __$ReviewCopyWithImpl;
@override @useResult
$Res call({
 String orderId, int rating, List<String> tags, String? comment
});




}
/// @nodoc
class __$ReviewCopyWithImpl<$Res>
    implements _$ReviewCopyWith<$Res> {
  __$ReviewCopyWithImpl(this._self, this._then);

  final _Review _self;
  final $Res Function(_Review) _then;

/// Create a copy of Review
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? rating = null,Object? tags = null,Object? comment = freezed,}) {
  return _then(_Review(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as String,rating: null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as int,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,comment: freezed == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
