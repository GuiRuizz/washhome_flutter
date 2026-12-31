// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wash_service.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WashService {

 String get id; String get name; String get description; int get durationMin;/// In reais. Screens show [prices].
 double get basePrice;/// Catalog only: price per vehicle type, in the minor unit of the country's currency.
 Map<String, int> get prices; String get icon;/// Interior, glass or seats: not offered for motorcycles.
 bool get carOnly;
/// Create a copy of WashService
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WashServiceCopyWith<WashService> get copyWith => _$WashServiceCopyWithImpl<WashService>(this as WashService, _$identity);

  /// Serializes this WashService to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WashService;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WashService&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.durationMin, _this.durationMin) || other.durationMin == _this.durationMin)&&(identical(other.basePrice, _this.basePrice) || other.basePrice == _this.basePrice)&&const DeepCollectionEquality().equals(other.prices, _this.prices)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.carOnly, _this.carOnly) || other.carOnly == _this.carOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WashService;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.durationMin,_this.basePrice,const DeepCollectionEquality().hash(_this.prices),_this.icon,_this.carOnly);
}

@override
String toString() {
  final _this = this as WashService;
  return 'WashService(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, durationMin: ${_this.durationMin}, basePrice: ${_this.basePrice}, prices: ${_this.prices}, icon: ${_this.icon}, carOnly: ${_this.carOnly})';
}


}

/// @nodoc
abstract mixin class $WashServiceCopyWith<$Res>  {
  factory $WashServiceCopyWith(WashService value, $Res Function(WashService) _then) = _$WashServiceCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, int durationMin, double basePrice, Map<String, int> prices, String icon, bool carOnly
});




}
/// @nodoc
class _$WashServiceCopyWithImpl<$Res>
    implements $WashServiceCopyWith<$Res> {
  _$WashServiceCopyWithImpl(this._self, this._then);

  final WashService _self;
  final $Res Function(WashService) _then;

/// Create a copy of WashService
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? durationMin = null,Object? basePrice = null,Object? prices = null,Object? icon = null,Object? carOnly = null,}) {
  return _then(WashService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,prices: null == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,carOnly: null == carOnly ? _self.carOnly : carOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WashService].
extension WashServicePatterns on WashService {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WashService value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WashService() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WashService value)  $default,){
final _that = this;
switch (_that) {
case _WashService():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WashService value)?  $default,){
final _that = this;
switch (_that) {
case _WashService() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int durationMin,  double basePrice,  Map<String, int> prices,  String icon,  bool carOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WashService() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.durationMin,_that.basePrice,_that.prices,_that.icon,_that.carOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  int durationMin,  double basePrice,  Map<String, int> prices,  String icon,  bool carOnly)  $default,) {final _that = this;
switch (_that) {
case _WashService():
return $default(_that.id,_that.name,_that.description,_that.durationMin,_that.basePrice,_that.prices,_that.icon,_that.carOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  int durationMin,  double basePrice,  Map<String, int> prices,  String icon,  bool carOnly)?  $default,) {final _that = this;
switch (_that) {
case _WashService() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.durationMin,_that.basePrice,_that.prices,_that.icon,_that.carOnly);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WashService implements WashService {
  const _WashService({required this.id, required this.name, required this.description, required this.durationMin, required this.basePrice,  Map<String, int> prices = const <String, int>{}, this.icon = 'sparkle', this.carOnly = false}): _prices = prices;
  factory _WashService.fromJson(Map<String, dynamic> json) => _$WashServiceFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  int durationMin;
/// In reais. Screens show [prices].
@override final  double basePrice;
/// Catalog only: price per vehicle type, in the minor unit of the country's currency.
 final  Map<String, int> _prices;
/// Catalog only: price per vehicle type, in the minor unit of the country's currency.
@override@JsonKey() Map<String, int> get prices {
  if (_prices is EqualUnmodifiableMapView) return _prices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_prices);
}

@override@JsonKey() final  String icon;
/// Interior, glass or seats: not offered for motorcycles.
@override@JsonKey() final  bool carOnly;

/// Create a copy of WashService
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WashServiceCopyWith<_WashService> get copyWith => __$WashServiceCopyWithImpl<_WashService>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WashServiceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WashService&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.durationMin, durationMin) || other.durationMin == durationMin)&&(identical(other.basePrice, basePrice) || other.basePrice == basePrice)&&const DeepCollectionEquality().equals(other.prices, _prices)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.carOnly, carOnly) || other.carOnly == carOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,durationMin,basePrice,const DeepCollectionEquality().hash(_prices),icon,carOnly);
}

@override
String toString() {
    return 'WashService(id: $id, name: $name, description: $description, durationMin: $durationMin, basePrice: $basePrice, prices: $prices, icon: $icon, carOnly: $carOnly)';
}


}

/// @nodoc
abstract mixin class _$WashServiceCopyWith<$Res> implements $WashServiceCopyWith<$Res> {
  factory _$WashServiceCopyWith(_WashService value, $Res Function(_WashService) _then) = __$WashServiceCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, int durationMin, double basePrice, Map<String, int> prices, String icon, bool carOnly
});




}
/// @nodoc
class __$WashServiceCopyWithImpl<$Res>
    implements _$WashServiceCopyWith<$Res> {
  __$WashServiceCopyWithImpl(this._self, this._then);

  final _WashService _self;
  final $Res Function(_WashService) _then;

/// Create a copy of WashService
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? durationMin = null,Object? basePrice = null,Object? prices = null,Object? icon = null,Object? carOnly = null,}) {
  return _then(_WashService(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,durationMin: null == durationMin ? _self.durationMin : durationMin // ignore: cast_nullable_to_non_nullable
as int,basePrice: null == basePrice ? _self.basePrice : basePrice // ignore: cast_nullable_to_non_nullable
as double,prices: null == prices ? _self._prices : prices // ignore: cast_nullable_to_non_nullable
as Map<String, int>,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,carOnly: null == carOnly ? _self.carOnly : carOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$AddOn {

@JsonKey(readValue: _catalogId) String get id; String get name; double get price;/// Catalog only: in the minor unit of the country's currency.
 int get priceCents; String get icon; bool get carOnly;
/// Create a copy of AddOn
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddOnCopyWith<AddOn> get copyWith => _$AddOnCopyWithImpl<AddOn>(this as AddOn, _$identity);

  /// Serializes this AddOn to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AddOn;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddOn&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.priceCents, _this.priceCents) || other.priceCents == _this.priceCents)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.carOnly, _this.carOnly) || other.carOnly == _this.carOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AddOn;
  return Object.hash(runtimeType,_this.id,_this.name,_this.price,_this.priceCents,_this.icon,_this.carOnly);
}

@override
String toString() {
  final _this = this as AddOn;
  return 'AddOn(id: ${_this.id}, name: ${_this.name}, price: ${_this.price}, priceCents: ${_this.priceCents}, icon: ${_this.icon}, carOnly: ${_this.carOnly})';
}


}

/// @nodoc
abstract mixin class $AddOnCopyWith<$Res>  {
  factory $AddOnCopyWith(AddOn value, $Res Function(AddOn) _then) = _$AddOnCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _catalogId) String id, String name, double price, int priceCents, String icon, bool carOnly
});




}
/// @nodoc
class _$AddOnCopyWithImpl<$Res>
    implements $AddOnCopyWith<$Res> {
  _$AddOnCopyWithImpl(this._self, this._then);

  final AddOn _self;
  final $Res Function(AddOn) _then;

/// Create a copy of AddOn
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? price = null,Object? priceCents = null,Object? icon = null,Object? carOnly = null,}) {
  return _then(AddOn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,carOnly: null == carOnly ? _self.carOnly : carOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AddOn].
extension AddOnPatterns on AddOn {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddOn value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddOn() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddOn value)  $default,){
final _that = this;
switch (_that) {
case _AddOn():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddOn value)?  $default,){
final _that = this;
switch (_that) {
case _AddOn() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _catalogId)  String id,  String name,  double price,  int priceCents,  String icon,  bool carOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddOn() when $default != null:
return $default(_that.id,_that.name,_that.price,_that.priceCents,_that.icon,_that.carOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _catalogId)  String id,  String name,  double price,  int priceCents,  String icon,  bool carOnly)  $default,) {final _that = this;
switch (_that) {
case _AddOn():
return $default(_that.id,_that.name,_that.price,_that.priceCents,_that.icon,_that.carOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _catalogId)  String id,  String name,  double price,  int priceCents,  String icon,  bool carOnly)?  $default,) {final _that = this;
switch (_that) {
case _AddOn() when $default != null:
return $default(_that.id,_that.name,_that.price,_that.priceCents,_that.icon,_that.carOnly);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddOn implements AddOn {
  const _AddOn({@JsonKey(readValue: _catalogId) required this.id, required this.name, required this.price, this.priceCents = 0, this.icon = 'plus', this.carOnly = false});
  factory _AddOn.fromJson(Map<String, dynamic> json) => _$AddOnFromJson(json);

@override@JsonKey(readValue: _catalogId) final  String id;
@override final  String name;
@override final  double price;
/// Catalog only: in the minor unit of the country's currency.
@override@JsonKey() final  int priceCents;
@override@JsonKey() final  String icon;
@override@JsonKey() final  bool carOnly;

/// Create a copy of AddOn
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddOnCopyWith<_AddOn> get copyWith => __$AddOnCopyWithImpl<_AddOn>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddOnToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddOn&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.price, price) || other.price == price)&&(identical(other.priceCents, priceCents) || other.priceCents == priceCents)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.carOnly, carOnly) || other.carOnly == carOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,price,priceCents,icon,carOnly);
}

@override
String toString() {
    return 'AddOn(id: $id, name: $name, price: $price, priceCents: $priceCents, icon: $icon, carOnly: $carOnly)';
}


}

/// @nodoc
abstract mixin class _$AddOnCopyWith<$Res> implements $AddOnCopyWith<$Res> {
  factory _$AddOnCopyWith(_AddOn value, $Res Function(_AddOn) _then) = __$AddOnCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _catalogId) String id, String name, double price, int priceCents, String icon, bool carOnly
});




}
/// @nodoc
class __$AddOnCopyWithImpl<$Res>
    implements _$AddOnCopyWith<$Res> {
  __$AddOnCopyWithImpl(this._self, this._then);

  final _AddOn _self;
  final $Res Function(_AddOn) _then;

/// Create a copy of AddOn
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? price = null,Object? priceCents = null,Object? icon = null,Object? carOnly = null,}) {
  return _then(_AddOn(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,priceCents: null == priceCents ? _self.priceCents : priceCents // ignore: cast_nullable_to_non_nullable
as int,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,carOnly: null == carOnly ? _self.carOnly : carOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
