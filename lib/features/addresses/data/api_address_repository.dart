import '../../../core/domain/entities/address.dart';
import '../../../core/domain/entities/enums.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/address_repository.dart';

class ApiAddressRepository implements AddressRepository {
  ApiAddressRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<Address>> getAddresses() async {
    final data = await _api.get('/addresses');
    return (data as List)
        .map((e) => _fromJson((e as Map).cast<String, dynamic>()))
        .toList();
  }

  @override
  Future<Address> addAddress(Address address) async {
    final data = await _api.post('/addresses', body: _toJson(address), auth: true);
    return _fromJson((data as Map).cast<String, dynamic>());
  }

  @override
  Future<Address> updateAddress(Address address) async {
    final data = await _api.put('/addresses/${address.id}', body: _toJson(address));
    return _fromJson((data as Map).cast<String, dynamic>());
  }

  @override
  Future<void> deleteAddress(String id) async {
    await _api.delete('/addresses/$id');
  }

  @override
  Future<CepInfo> lookupCep(String cep) async {
    final normalized = cep.replaceAll(RegExp(r'\D'), '');
    final data = await _api.get('/cep/$normalized', auth: true);
    final map = (data as Map).cast<String, dynamic>();
    return CepInfo(
      street: '${map['street'] ?? ''}',
      district: '${map['district'] ?? ''}',
      city: '${map['city'] ?? ''}',
      state: '${map['state'] ?? ''}',
    );
  }

  Map<String, dynamic> _toJson(Address address) => {
        'label': address.label,
        'kind': address.kind.value,
        'street': address.street,
        'number': address.number,
        'complement': address.complement ?? '',
        'district': address.district,
        'city': address.city,
        'state': address.state,
        'zip': address.zip,
        'lat': address.lat,
        'lng': address.lng,
        'notes': address.notes ?? '',
        'hasWaterAndPower': address.hasWaterAndPower,
        'country': address.country,
      };

  Address _fromJson(Map<String, dynamic> json) {
    return Address(
      id: '${json['id']}',
      label: '${json['label'] ?? ''}',
      kind: AddressKind.values.firstWhere(
        (e) => e.value == json['kind'],
        orElse: () => AddressKind.home,
      ),
      street: '${json['street'] ?? ''}',
      number: '${json['number'] ?? ''}',
      complement: (json['complement'] as String?)?.isEmpty == true
          ? null
          : json['complement'] as String?,
      district: '${json['district'] ?? ''}',
      city: '${json['city'] ?? ''}',
      state: '${json['state'] ?? ''}',
      zip: '${json['zip'] ?? ''}',
      lat: (json['lat'] as num?)?.toDouble() ?? 0,
      lng: (json['lng'] as num?)?.toDouble() ?? 0,
      notes: (json['notes'] as String?)?.isEmpty == true ? null : json['notes'] as String?,
      hasWaterAndPower: json['hasWaterAndPower'] == true,
      country: '${json['country'] ?? 'BR'}',
    );
  }
}
