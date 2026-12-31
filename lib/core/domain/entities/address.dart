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
    /// Optional outside Brazil.
    @Default('') String district,
    required String city,
    required String state,
    required String zip,
    required double lat,
    required double lng,
    String? notes,
    @Default(false) bool hasWaterAndPower,
    /// ISO 3166 code; sets the currency of the washes here.
    @Default('BR') String country,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
}

extension AddressX on Address {
  String get _district => district.isEmpty ? '' : ' - $district';
  String get shortAddress => '$street, $number$_district';
  String get fullAddress =>
      '$street, $number${complement != null && complement!.isNotEmpty ? ', $complement' : ''}$_district, $city - $state';
}
