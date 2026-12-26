import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'vehicle.freezed.dart';
part 'vehicle.g.dart';

@freezed
abstract class Vehicle with _$Vehicle {
  const factory Vehicle({
    required String id,
    required String brand,
    required String model,
    required String color,
    /// "#rrggbb"; empty on vehicles saved before the colour dropdown.
    @Default('') String colorHex,
    required String plate,
    @Default(VehicleType.hatch) VehicleType type,
    @Default(false) bool isPrimary,
  }) = _Vehicle;

  factory Vehicle.fromJson(Map<String, dynamic> json) => _$VehicleFromJson(json);
}

extension VehicleX on Vehicle {
  String get displayName => '$brand $model';
}
