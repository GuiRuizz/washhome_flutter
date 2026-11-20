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
mixin _$BookingState {

 int get step; String? get vehicleId; String? get serviceId; List<String> get addOnIds; String? get addressId; DateTime? get selectedDate; DateTime? get selectedTime; String? get couponCode; double get discountRate; bool get couponApplied; PaymentMethod get paymentMethod; bool get submitting;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BookingState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&(identical(other.step, _this.step) || other.step == _this.step)&&(identical(other.vehicleId, _this.vehicleId) || other.vehicleId == _this.vehicleId)&&(identical(other.serviceId, _this.serviceId) || other.serviceId == _this.serviceId)&&const DeepCollectionEquality().equals(other.addOnIds, _this.addOnIds)&&(identical(other.addressId, _this.addressId) || other.addressId == _this.addressId)&&(identical(other.selectedDate, _this.selectedDate) || other.selectedDate == _this.selectedDate)&&(identical(other.selectedTime, _this.selectedTime) || other.selectedTime == _this.selectedTime)&&(identical(other.couponCode, _this.couponCode) || other.couponCode == _this.couponCode)&&(identical(other.discountRate, _this.discountRate) || other.discountRate == _this.discountRate)&&(identical(other.couponApplied, _this.couponApplied) || other.couponApplied == _this.couponApplied)&&(identical(other.paymentMethod, _this.paymentMethod) || other.paymentMethod == _this.paymentMethod)&&(identical(other.submitting, _this.submitting) || other.submitting == _this.submitting));
}


@override
int get hashCode {
  final _this = this as BookingState;
  return Object.hash(runtimeType,_this.step,_this.vehicleId,_this.serviceId,const DeepCollectionEquality().hash(_this.addOnIds),_this.addressId,_this.selectedDate,_this.selectedTime,_this.couponCode,_this.discountRate,_this.couponApplied,_this.paymentMethod,_this.submitting);
}

@override
String toString() {
  final _this = this as BookingState;
  return 'BookingState(step: ${_this.step}, vehicleId: ${_this.vehicleId}, serviceId: ${_this.serviceId}, addOnIds: ${_this.addOnIds}, addressId: ${_this.addressId}, selectedDate: ${_this.selectedDate}, selectedTime: ${_this.selectedTime}, couponCode: ${_this.couponCode}, discountRate: ${_this.discountRate}, couponApplied: ${_this.couponApplied}, paymentMethod: ${_this.paymentMethod}, submitting: ${_this.submitting})';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 int step, String? vehicleId, String? serviceId, List<String> addOnIds, String? addressId, DateTime? selectedDate, DateTime? selectedTime, String? couponCode, double discountRate, bool couponApplied, PaymentMethod paymentMethod, bool submitting
});




}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? step = null,Object? vehicleId = freezed,Object? serviceId = freezed,Object? addOnIds = null,Object? addressId = freezed,Object? selectedDate = freezed,Object? selectedTime = freezed,Object? couponCode = freezed,Object? discountRate = null,Object? couponApplied = null,Object? paymentMethod = null,Object? submitting = null,}) {
  return _then(BookingState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,addOnIds: null == addOnIds ? _self.addOnIds : addOnIds // ignore: cast_nullable_to_non_nullable
as List<String>,addressId: freezed == addressId ? _self.addressId : addressId // ignore: cast_nullable_to_non_nullable
as String?,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedTime: freezed == selectedTime ? _self.selectedTime : selectedTime // ignore: cast_nullable_to_non_nullable
as DateTime?,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,discountRate: null == discountRate ? _self.discountRate : discountRate // ignore: cast_nullable_to_non_nullable
as double,couponApplied: null == couponApplied ? _self.couponApplied : couponApplied // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int step,  String? vehicleId,  String? serviceId,  List<String> addOnIds,  String? addressId,  DateTime? selectedDate,  DateTime? selectedTime,  String? couponCode,  double discountRate,  bool couponApplied,  PaymentMethod paymentMethod,  bool submitting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.step,_that.vehicleId,_that.serviceId,_that.addOnIds,_that.addressId,_that.selectedDate,_that.selectedTime,_that.couponCode,_that.discountRate,_that.couponApplied,_that.paymentMethod,_that.submitting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int step,  String? vehicleId,  String? serviceId,  List<String> addOnIds,  String? addressId,  DateTime? selectedDate,  DateTime? selectedTime,  String? couponCode,  double discountRate,  bool couponApplied,  PaymentMethod paymentMethod,  bool submitting)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.step,_that.vehicleId,_that.serviceId,_that.addOnIds,_that.addressId,_that.selectedDate,_that.selectedTime,_that.couponCode,_that.discountRate,_that.couponApplied,_that.paymentMethod,_that.submitting);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int step,  String? vehicleId,  String? serviceId,  List<String> addOnIds,  String? addressId,  DateTime? selectedDate,  DateTime? selectedTime,  String? couponCode,  double discountRate,  bool couponApplied,  PaymentMethod paymentMethod,  bool submitting)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.step,_that.vehicleId,_that.serviceId,_that.addOnIds,_that.addressId,_that.selectedDate,_that.selectedTime,_that.couponCode,_that.discountRate,_that.couponApplied,_that.paymentMethod,_that.submitting);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState implements BookingState {
  const _BookingState({this.step = 0, this.vehicleId, this.serviceId,  List<String> addOnIds = const <String>[], this.addressId, this.selectedDate, this.selectedTime, this.couponCode, this.discountRate = 0.0, this.couponApplied = false, this.paymentMethod = PaymentMethod.pix, this.submitting = false}): _addOnIds = addOnIds;
  

@override@JsonKey() final  int step;
@override final  String? vehicleId;
@override final  String? serviceId;
 final  List<String> _addOnIds;
@override@JsonKey() List<String> get addOnIds {
  if (_addOnIds is EqualUnmodifiableListView) return _addOnIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_addOnIds);
}

@override final  String? addressId;
@override final  DateTime? selectedDate;
@override final  DateTime? selectedTime;
@override final  String? couponCode;
@override@JsonKey() final  double discountRate;
@override@JsonKey() final  bool couponApplied;
@override@JsonKey() final  PaymentMethod paymentMethod;
@override@JsonKey() final  bool submitting;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&(identical(other.step, step) || other.step == step)&&(identical(other.vehicleId, vehicleId) || other.vehicleId == vehicleId)&&(identical(other.serviceId, serviceId) || other.serviceId == serviceId)&&const DeepCollectionEquality().equals(other.addOnIds, _addOnIds)&&(identical(other.addressId, addressId) || other.addressId == addressId)&&(identical(other.selectedDate, selectedDate) || other.selectedDate == selectedDate)&&(identical(other.selectedTime, selectedTime) || other.selectedTime == selectedTime)&&(identical(other.couponCode, couponCode) || other.couponCode == couponCode)&&(identical(other.discountRate, discountRate) || other.discountRate == discountRate)&&(identical(other.couponApplied, couponApplied) || other.couponApplied == couponApplied)&&(identical(other.paymentMethod, paymentMethod) || other.paymentMethod == paymentMethod)&&(identical(other.submitting, submitting) || other.submitting == submitting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,step,vehicleId,serviceId,const DeepCollectionEquality().hash(_addOnIds),addressId,selectedDate,selectedTime,couponCode,discountRate,couponApplied,paymentMethod,submitting);
}

@override
String toString() {
    return 'BookingState(step: $step, vehicleId: $vehicleId, serviceId: $serviceId, addOnIds: $addOnIds, addressId: $addressId, selectedDate: $selectedDate, selectedTime: $selectedTime, couponCode: $couponCode, discountRate: $discountRate, couponApplied: $couponApplied, paymentMethod: $paymentMethod, submitting: $submitting)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 int step, String? vehicleId, String? serviceId, List<String> addOnIds, String? addressId, DateTime? selectedDate, DateTime? selectedTime, String? couponCode, double discountRate, bool couponApplied, PaymentMethod paymentMethod, bool submitting
});




}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? step = null,Object? vehicleId = freezed,Object? serviceId = freezed,Object? addOnIds = null,Object? addressId = freezed,Object? selectedDate = freezed,Object? selectedTime = freezed,Object? couponCode = freezed,Object? discountRate = null,Object? couponApplied = null,Object? paymentMethod = null,Object? submitting = null,}) {
  return _then(_BookingState(
step: null == step ? _self.step : step // ignore: cast_nullable_to_non_nullable
as int,vehicleId: freezed == vehicleId ? _self.vehicleId : vehicleId // ignore: cast_nullable_to_non_nullable
as String?,serviceId: freezed == serviceId ? _self.serviceId : serviceId // ignore: cast_nullable_to_non_nullable
as String?,addOnIds: null == addOnIds ? _self._addOnIds : addOnIds // ignore: cast_nullable_to_non_nullable
as List<String>,addressId: freezed == addressId ? _self.addressId : addressId // ignore: cast_nullable_to_non_nullable
as String?,selectedDate: freezed == selectedDate ? _self.selectedDate : selectedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,selectedTime: freezed == selectedTime ? _self.selectedTime : selectedTime // ignore: cast_nullable_to_non_nullable
as DateTime?,couponCode: freezed == couponCode ? _self.couponCode : couponCode // ignore: cast_nullable_to_non_nullable
as String?,discountRate: null == discountRate ? _self.discountRate : discountRate // ignore: cast_nullable_to_non_nullable
as double,couponApplied: null == couponApplied ? _self.couponApplied : couponApplied // ignore: cast_nullable_to_non_nullable
as bool,paymentMethod: null == paymentMethod ? _self.paymentMethod : paymentMethod // ignore: cast_nullable_to_non_nullable
as PaymentMethod,submitting: null == submitting ? _self.submitting : submitting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
