// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CarChoice {

 String get vehicleId; String? get serviceId; List<String> get addOnIds;
/// Create a copy of CarChoice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CarChoiceCopyWith<CarChoice> get copyWith => _$CarChoiceCopyWithImpl<CarChoice>(this as CarChoice, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CarChoice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CarChoice&&(identical(other.vehicleId, _this.vehicleId) || other.vehicleId == _this.vehicleId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&const DeepCollectionEquality().equals(other.addOnIds, _this.addOnIds));
}


@override
int get hashCode {
  final _this = this as CarChoice;
  return Object.hash(runtimeType,_this.vehicleId,_this.serviceId,const DeepCollectionEquality().hash(_this.addOnIds));
}

@override
String toString() {
  final _this = this as CarChoice;
  return 'CarChoice(vehicleId: ${_this.vehicleId}, serviceId: ${_this.serviceId}, addOnIds: ${_this.addOnIds})';
}


}

/// @nodoc
abstract mixin class $CarChoiceCopyWith<$Res>  {
  factory $CarChoiceCopyWith(CarChoice value, $Res Function(CarChoice) _then) = _$CarChoiceCopyWithImpl;
@useResult
$Res call({
 String vehicleId, String? serviceId, List<String> addOnIds
});




}
/// @nodoc
class _$CarChoiceCopyWithImpl<$Res>
    implements $CarChoiceCopyWith<$Res> {
  _$CarChoiceCopyWithImpl(this._self, this._then);

  final CarChoice _self;
  final $Res Function(CarChoice) _then;

/// Create a copy of CarChoice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vehicleId = null,Object? serviceId = freezed,Object? addOnIds = null,}) {
  return _then(CarChoice(
vehicleId: null == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as String,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,addOnIds: null == addOnIds ? _self.addOnIds : addOnIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [CarChoice].
extension CarChoicePatterns on CarChoice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CarChoice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CarChoice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CarChoice value)  $default,){
final _that = this;
switch (_that) {
case _CarChoice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CarChoice value)?  $default,){
final _that = this;
switch (_that) {
case _CarChoice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String vehicleId,  String? serviceId,  List<String> addOnIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CarChoice() when $default != null:
return $default(_that.vehicleId,_that.serviceId,_that.addOnIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String vehicleId,  String? serviceId,  List<String> addOnIds)  $default,) {final _that = this;
switch (_that) {
case _CarChoice():
return $default(_that.vehicleId,_that.serviceId,_that.addOnIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String vehicleId,  String? serviceId,  List<String> addOnIds)?  $default,) {final _that = this;
switch (_that) {
case _CarChoice() when $default != null:
return $default(_that.vehicleId,_that.serviceId,_that.addOnIds);case _:
  return null;

}
}

}

/// @nodoc


class _CarChoice implements CarChoice {
  const _CarChoice({required this.vehicleId, this.serviceId,  List<String> addOnIds = const <String>[]}): _addOnIds = addOnIds;
  

@override final  String vehicleId;
@override final  String? serviceId;
 final  List<String> _addOnIds;
@override@JsonKey() List<String> get addOnIds {
  if (_addOnIds is EqualUnmodifiableListView) return _addOnIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addOnIds);
}


/// Create a copy of CarChoice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CarChoiceCopyWith<_CarChoice> get copyWith => __$CarChoiceCopyWithImpl<_CarChoice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CarChoice&&(identical(other.vehicleId, vehicleId) || other.vehicleId == vehicleId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&const DeepCollectionEquality().equals(other.addOnIds, _addOnIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,vehicleId,serviceId,const DeepCollectionEquality().hash(_addOnIds));
}

@override
String toString() {
    return 'CarChoice(vehicleId: $vehicleId, serviceId: $serviceId, addOnIds: $addOnIds)';
}


}

/// @nodoc
abstract mixin class _$CarChoiceCopyWith<$Res> implements $CarChoiceCopyWith<$Res> {
  factory _$CarChoiceCopyWith(_CarChoice value, $Res Function(_CarChoice) _then) = __$CarChoiceCopyWithImpl;
@override @useResult
$Res call({
 String vehicleId, String? serviceId, List<String> addOnIds
});




}
/// @nodoc
class __$CarChoiceCopyWithImpl<$Res>
    implements _$CarChoiceCopyWith<$Res> {
  __$CarChoiceCopyWithImpl(this._self, this._then);

  final _CarChoice _self;
  final $Res Function(_CarChoice) _then;

/// Create a copy of CarChoice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vehicleId = null,Object? serviceId = freezed,Object? addOnIds = null,}) {
  return _then(_CarChoice(
vehicleId: null == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as String,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,addOnIds: null == addOnIds ? _self._addOnIds : addOnIds // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$BookingState {

 int get step; List<CarChoice> get cars;/// Car whose service is being picked in the "Serviço" step.
 int get activeCar; String? get addressId;/// "Agora": the API calls the available Washers right after payment.
 bool get onDemand; DateTime? get selectedDate; DateTime? get selectedTime; String? get couponCode; double get discountRate; bool get couponApplied; PaymentMethod get paymentMethod; bool get submitting;/// Detail: a shop quotes every car instead of catalog services.
 bool get detail;/// Detail shop, chosen among those free at [selectedTime].
 DetailShopCard? get shop;/// Detail: the shop's options picked.
 List<String> get picked;/// Detail: optional details for the shop.
 String get notes;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&(identical(other.step, _this.step) || other.step == _this.step)&&const DeepCollectionEquality().equals(other.cars, _this.cars)&&(identical(other.activeCar, _this.activeCar) || other.activeCar == _this.activeCar)&&(identical(other.addressId, _this.addressId) || other.addressId == _this.addressId)&&(identical(other.onDemand, _this.onDemand) || other.onDemand == _this.onDemand)&&(identical(other.selectedDate, _this.selectedDate) || other.selectedDate == _this.selectedDate)&&(identical(other.selectedTime, _this.selectedTime) || other.selectedTime == _this.selectedTime)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.discountRate, _this.discountRate) || other.discountRate == _this.discountRate)&&(identical(other.couponApplied, _this.couponApplied) || other.couponApplied == _this.couponApplied)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.shop, _this.shop) || other.shop == _this.shop)&&const DeepCollectionEquality().equals(other.picked, _this.picked)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}


@override
int get hashCode {
  final _this = this as BookingState;
  return Object.hash(runtimeType,_this.step,const DeepCollectionEquality().hash(_this.cars),_this.activeCar,_this.addressId,_this.onDemand,_this.selectedDate,_this.selectedTime,_this.couponCode,_this.discountRate,_this.couponApplied,_this.paymentMethod,_this.submitting,_this.detail,_this.shop,const DeepCollectionEquality().hash(_this.picked),_this.notes);
}

@override
String toString() {
  final _this = this as BookingState;
  return 'BookingState(step: ${_this.step}, cars: ${_this.cars}, activeCar: ${_this.activeCar}, addressId: ${_this.addressId}, onDemand: ${_this.onDemand}, selectedDate: ${_this.selectedDate}, selectedTime: ${_this.selectedTime}, couponCode: ${_this.couponCode}, discountRate: ${_this.discountRate}, couponApplied: ${_this.couponApplied}, paymentMethod: ${_this.paymentMethod}, submitting: ${_this.submitting}, detail: ${_this.detail}, shop: ${_this.shop}, picked: ${_this.picked}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 int step, List<CarChoice> cars, int activeCar, String? addressId, bool onDemand, DateTime? selectedDate, DateTime? selectedTime, String? couponCode, double discountRate, bool couponApplied, PaymentMethod paymentMethod, bool submitting, bool detail, DetailShopCard? shop, List<String> picked, String notes
});


$DetailShopCardCopyWith<$Res>? get shop;

}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? cars = null,Object? activeCar = null,Object? addressId = freezed,Object? onDemand = null,Object? selectedDate = freezed,Object? selectedTime = freezed,Object? couponCode = freezed,Object? discountRate = null,Object? couponApplied = null,Object? paymentMethod = null,Object? submitting = null,Object? detail = null,Object? shop = freezed,Object? picked = null,Object? notes = null,}) {
  return _then(BookingState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,cars: null == cars ? _self.cars : cars // ignore: cast_nullable_to_non_nullable
as List<CarChoice>,activeCar: null == activeCar ? _self.activeCar : activeCar // ignore: cast_nullable_to_non_nullable
as int,addressId: freezed == addressId ? _self.addressId : addressId // ignore: cast_nullable_to_non_nullable
as String?,onDemand: null == onDemand ? _self.onDemand : onDemand // ignore: cast_nullable_to_non_nullable
as bool,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedTime: freezed == selectedTime ? _self.selectedTime : selectedTime // ignore: cast_nullable_to_non_nullable
as DateTime?,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,discountRate: null == discountRate ? _self.discountRate : discountRate // ignore: cast_nullable_to_non_nullable
as double,couponApplied: null == couponApplied ? _self.couponApplied : couponApplied // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as bool,shop: freezed == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as DetailShopCard?,picked: null == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as List<String>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of BookingState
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


/// Adds pattern-matching-related methods to [BookingState].
extension BookingStatePatterns on BookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingState value)  $default,){
final _that = this;
switch (_that) {
case _BookingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int step,  List<CarChoice> cars,  int activeCar,  String? addressId,  bool onDemand,  DateTime? selectedDate,  DateTime? selectedTime,  String? couponCode,  double discountRate,  bool couponApplied,  PaymentMethod paymentMethod,  bool submitting,  bool detail,  DetailShopCard? shop,  List<String> picked,  String notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.step,_that.cars,_that.activeCar,_that.addressId,_that.onDemand,_that.selectedDate,_that.selectedTime,_that.couponCode,_that.discountRate,_that.couponApplied,_that.paymentMethod,_that.submitting,_that.detail,_that.shop,_that.picked,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int step,  List<CarChoice> cars,  int activeCar,  String? addressId,  bool onDemand,  DateTime? selectedDate,  DateTime? selectedTime,  String? couponCode,  double discountRate,  bool couponApplied,  PaymentMethod paymentMethod,  bool submitting,  bool detail,  DetailShopCard? shop,  List<String> picked,  String notes)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.step,_that.cars,_that.activeCar,_that.addressId,_that.onDemand,_that.selectedDate,_that.selectedTime,_that.couponCode,_that.discountRate,_that.couponApplied,_that.paymentMethod,_that.submitting,_that.detail,_that.shop,_that.picked,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int step,  List<CarChoice> cars,  int activeCar,  String? addressId,  bool onDemand,  DateTime? selectedDate,  DateTime? selectedTime,  String? couponCode,  double discountRate,  bool couponApplied,  PaymentMethod paymentMethod,  bool submitting,  bool detail,  DetailShopCard? shop,  List<String> picked,  String notes)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.step,_that.cars,_that.activeCar,_that.addressId,_that.onDemand,_that.selectedDate,_that.selectedTime,_that.couponCode,_that.discountRate,_that.couponApplied,_that.paymentMethod,_that.submitting,_that.detail,_that.shop,_that.picked,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState implements BookingState {
  const _BookingState({this.step = 0,  List<CarChoice> cars = const <CarChoice>[], this.activeCar = 0, this.addressId, this.onDemand = false, this.selectedDate, this.selectedTime, this.couponCode, this.discountRate = 0.0, this.couponApplied = false, this.paymentMethod = PaymentMethod.pix, this.submitting = false, this.detail = false, this.shop,  List<String> picked = const <String>[], this.notes = ''}): _cars = cars,_picked = picked;
  

@override@JsonKey() final  int step;
 final  List<CarChoice> _cars;
@override@JsonKey() List<CarChoice> get cars {
  if (_cars is EqualUnmodifiableListView) return _cars;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cars);
}

/// Car whose service is being picked in the "Serviço" step.
@override@JsonKey() final  int activeCar;
@override final  String? addressId;
/// "Agora": the API calls the available Washers right after payment.
@override@JsonKey() final  bool onDemand;
@override final  DateTime? selectedDate;
@override final  DateTime? selectedTime;
@override final  String? couponCode;
@override@JsonKey() final  double discountRate;
@override@JsonKey() final  bool couponApplied;
@override@JsonKey() final  PaymentMethod paymentMethod;
@override@JsonKey() final  bool submitting;
/// Detail: a shop quotes every car instead of catalog services.
@override@JsonKey() final  bool detail;
/// Detail shop, chosen among those free at [selectedTime].
@override final  DetailShopCard? shop;
/// Detail: the shop's options picked.
 final  List<String> _picked;
/// Detail: the shop's options picked.
@override@JsonKey() List<String> get picked {
  if (_picked is EqualUnmodifiableListView) return _picked;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_picked);
}

/// Detail: optional details for the shop.
@override@JsonKey() final  String notes;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&(identical(other.step, step) || other.step == step)&&const DeepCollectionEquality().equals(other.cars, _cars)&&(identical(other.activeCar, activeCar) || other.activeCar == activeCar)&&(identical(other.addressId, addressId) || other.addressId == addressId)&&(identical(other.onDemand, onDemand) || other.onDemand == onDemand)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.selectedTime, selectedTime) || other.selectedTime == selectedTime)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.discountRate, discountRate) || other.discountRate == discountRate)&&(identical(other.couponApplied, couponApplied) || other.couponApplied == couponApplied)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.submitting, submitting) || other.submitting == submitting)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.shop, shop) || other.shop == shop)&&const DeepCollectionEquality().equals(other.picked, _picked)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,const DeepCollectionEquality().hash(_cars),activeCar,addressId,onDemand,selectedDate,selectedTime,couponCode,discountRate,couponApplied,paymentMethod,submitting,detail,shop,const DeepCollectionEquality().hash(_picked),notes);
}

@override
String toString() {
    return 'BookingState(step: $step, cars: $cars, activeCar: $activeCar, addressId: $addressId, onDemand: $onDemand, selectedDate: $selectedDate, selectedTime: $selectedTime, couponCode: $couponCode, discountRate: $discountRate, couponApplied: $couponApplied, paymentMethod: $paymentMethod, submitting: $submitting, detail: $detail, shop: $shop, picked: $picked, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 int step, List<CarChoice> cars, int activeCar, String? addressId, bool onDemand, DateTime? selectedDate, DateTime? selectedTime, String? couponCode, double discountRate, bool couponApplied, PaymentMethod paymentMethod, bool submitting, bool detail, DetailShopCard? shop, List<String> picked, String notes
});


@override $DetailShopCardCopyWith<$Res>? get shop;

}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? cars = null,Object? activeCar = null,Object? addressId = freezed,Object? onDemand = null,Object? selectedDate = freezed,Object? selectedTime = freezed,Object? couponCode = freezed,Object? discountRate = null,Object? couponApplied = null,Object? paymentMethod = null,Object? submitting = null,Object? detail = null,Object? shop = freezed,Object? picked = null,Object? notes = null,}) {
  return _then(_BookingState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,cars: null == cars ? _self._cars : cars // ignore: cast_nullable_to_non_nullable
as List<CarChoice>,activeCar: null == activeCar ? _self.activeCar : activeCar // ignore: cast_nullable_to_non_nullable
as int,addressId: freezed == addressId ? _self.addressId : addressId // ignore: cast_nullable_to_non_nullable
as String?,onDemand: null == onDemand ? _self.onDemand : onDemand // ignore: cast_nullable_to_non_nullable
as bool,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedTime: freezed == selectedTime ? _self.selectedTime : selectedTime // ignore: cast_nullable_to_non_nullable
as DateTime?,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,discountRate: null == discountRate ? _self.discountRate : discountRate // ignore: cast_nullable_to_non_nullable
as double,couponApplied: null == couponApplied ? _self.couponApplied : couponApplied // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as bool,shop: freezed == shop ? _self.shop : shop // ignore: cast_nullable_to_non_nullable
as DetailShopCard?,picked: null == picked ? _self._picked : picked // ignore: cast_nullable_to_non_nullable
as List<String>,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of BookingState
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

// dart format on
