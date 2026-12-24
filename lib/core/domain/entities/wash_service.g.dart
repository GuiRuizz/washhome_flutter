// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wash_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WashService _$WashServiceFromJson(Map<String, dynamic> json) => _WashService(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  durationMin: (json['durationMin'] as num).toInt(),
  basePrice: (json['basePrice'] as num).toDouble(),
  icon: json['icon'] as String? ?? 'sparkle',
  carOnly: json['carOnly'] as bool? ?? false,
);

Map<String, dynamic> _$WashServiceToJson(_WashService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'durationMin': instance.durationMin,
      'basePrice': instance.basePrice,
      'icon': instance.icon,
      'carOnly': instance.carOnly,
    };

_AddOn _$AddOnFromJson(Map<String, dynamic> json) => _AddOn(
  id: _catalogId(json, 'id') as String,
  name: json['name'] as String,
  price: (json['price'] as num).toDouble(),
  icon: json['icon'] as String? ?? 'plus',
  carOnly: json['carOnly'] as bool? ?? false,
);

Map<String, dynamic> _$AddOnToJson(_AddOn instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'price': instance.price,
  'icon': instance.icon,
  'carOnly': instance.carOnly,
};
