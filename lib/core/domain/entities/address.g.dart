// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  id: json['id'] as String,
  label: json['label'] as String,
  kind: $enumDecode(_$AddressKindEnumMap, json['kind']),
  street: json['street'] as String,
  number: json['number'] as String,
  complement: json['complement'] as String?,
  district: json['district'] as String? ?? '',
  city: json['city'] as String,
  state: json['state'] as String,
  zip: json['zip'] as String,
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
  notes: json['notes'] as String?,
  hasWaterAndPower: json['hasWaterAndPower'] as bool? ?? false,
  country: json['country'] as String? ?? 'BR',
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'kind': _$AddressKindEnumMap[instance.kind]!,
  'street': instance.street,
  'number': instance.number,
  'complement': instance.complement,
  'district': instance.district,
  'city': instance.city,
  'state': instance.state,
  'zip': instance.zip,
  'lat': instance.lat,
  'lng': instance.lng,
  'notes': instance.notes,
  'hasWaterAndPower': instance.hasWaterAndPower,
  'country': instance.country,
};

const _$AddressKindEnumMap = {
  AddressKind.home: 'home',
  AddressKind.work: 'work',
  AddressKind.other: 'other',
};
