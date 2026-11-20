import 'package:freezed_annotation/freezed_annotation.dart';
import 'enums.dart';

part 'address.freezed.dart';
part 'address.g.dart';

@freezed
abstract class Address with _$Address {
  const factory Address({
    required String id,
    required String label,
    required AddressKind kind,
    required String street,
    required String number,
    String? complement,
    required String district,
    required String city,
    required String state,
    required String zip,
    required double lat,
    required double lng,
    String? notes,
    @Default(false) bool hasWaterAndPower,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
}

extension AddressX on Address {
  String get shortAddress => '$street, $number - $district';
  String get fullAddress =>
      '$street, $number${complement != null && complement!.isNotEmpty ? ', $complement' : ''} - $district, $city - $state';
}
