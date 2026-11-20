import '../../../../core/domain/entities/address.dart';

/// Minimal result of a mock CEP lookup.
class CepInfo {
  const CepInfo({
    required this.street,
    required this.district,
    required this.city,
    required this.state,
  });

  final String street;
  final String district;
  final String city;
  final String state;
}

abstract interface class AddressRepository {
  Future<List<Address>> getAddresses();
  Future<Address> addAddress(Address address);
  Future<Address> updateAddress(Address address);
  Future<void> deleteAddress(String id);
  Future<CepInfo> lookupCep(String cep);
}
