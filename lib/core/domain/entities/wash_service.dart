import 'package:freezed_annotation/freezed_annotation.dart';

part 'wash_service.freezed.dart';
part 'wash_service.g.dart';

@freezed
abstract class WashService with _$WashService {
  const factory WashService({
    required String id,
    required String name,
    required String description,
    required int durationMin,
    required double basePrice,
    @Default('sparkle') String icon,
  }) = _WashService;

  factory WashService.fromJson(Map<String, dynamic> json) => _$WashServiceFromJson(json);
}

@freezed
abstract class AddOn with _$AddOn {
  const factory AddOn({
    // Order add-ons carry their own row id; addOnId is the catalog one.
    @JsonKey(readValue: _catalogId) required String id,
    required String name,
    required double price,
    @Default('plus') String icon,
  }) = _AddOn;

  factory AddOn.fromJson(Map<String, dynamic> json) => _$AddOnFromJson(json);
}

Object? _catalogId(Map<dynamic, dynamic> json, String key) => json['addOnId'] ?? json[key];
