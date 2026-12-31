import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'wash_service.freezed.dart';
part 'wash_service.g.dart';

@freezed
abstract class WashService with _$WashService {
  const factory WashService({
    required String id,
    required String name,
    required String description,
    required int durationMin,
    /// In reais. Screens show [prices].
    required double basePrice,
    /// Catalog only: price per vehicle type, in the minor unit of the country's currency.
    @Default(<String, int>{}) Map<String, int> prices,
    @Default('sparkle') String icon,
    /// Interior, glass or seats: not offered for motorcycles.
    @Default(false) bool carOnly,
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
    /// Catalog only: in the minor unit of the country's currency.
    @Default(0) int priceCents,
    @Default('plus') String icon,
    @Default(false) bool carOnly,
  }) = _AddOn;

  factory AddOn.fromJson(Map<String, dynamic> json) => _$AddOnFromJson(json);
}

/// Services and add-ons flagged carOnly are hidden for motorcycles (the API refuses them too).
bool fitsVehicle(bool carOnly, VehicleType? type) => type != VehicleType.moto || !carOnly;

Object? _catalogId(Map<dynamic, dynamic> json, String key) => json['addOnId'] ?? json[key];
