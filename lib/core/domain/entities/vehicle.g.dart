// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Vehicle _$VehicleFromJson(Map<String, dynamic> json) => _Vehicle(
  id: json['id'] as String,
  brand: json['brand'] as String,
  model: json['model'] as String,
  color: json['color'] as String,
  colorHex: json['colorHex'] as String? ?? '',
  plate: json['plate'] as String,
  type:
      $enumDecodeNullable(_$VehicleTypeEnumMap, json['type']) ??
      VehicleType.hatch,
  isPrimary: json['isPrimary'] as bool? ?? false,
);

Map<String, dynamic> _$VehicleToJson(_Vehicle instance) => <String, dynamic>{
  'id': instance.id,
  'brand': instance.brand,
  'model': instance.model,
  'color': instance.color,
  'colorHex': instance.colorHex,
  'plate': instance.plate,
  'type': _$VehicleTypeEnumMap[instance.type]!,
  'isPrimary': instance.isPrimary,
};

const _$VehicleTypeEnumMap = {
  VehicleType.hatch: 'hatch',
  VehicleType.sedan: 'sedan',
  VehicleType.suv: 'suv',
  VehicleType.pickup: 'pickup',
  VehicleType.van: 'van',
  VehicleType.moto: 'moto',
};
