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

/// Search result of an address abroad.
typedef PlaceSuggestion = ({String id, String text});

/// The suggestion picked; fields it does not have come empty.
typedef Place = ({
  String street,
  String number,
  String district,
  String city,
  String state,
  String zip,
  double lat,
  double lng,
});

abstract interface class AddressRepository {
  Future<List<Address>> getAddresses();
  Future<Address> addAddress(Address address);
  Future<Address> updateAddress(Address address);
  Future<void> deleteAddress(String id);
  Future<CepInfo> lookupCep(String cep);

  /// Addresses outside Brazil. [kind]: `postal_code` or `address`; [session]
  /// groups the searches of one address.
  Future<List<PlaceSuggestion>> suggestPlaces({
    required String country,
    required String kind,
    required String query,
    required String session,
  });
  Future<Place> getPlace(String id, String session);
}
