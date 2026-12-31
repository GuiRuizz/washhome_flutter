import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/address.dart';
import 'package:washhome_flutter/core/network/api_client.dart';
import 'package:washhome_flutter/core/storage/app_storage.dart';
import 'package:washhome_flutter/features/addresses/data/api_address_repository.dart';

class _EchoApi extends ApiClient {
  _EchoApi() : super(AppStorage());

  @override
  Future<dynamic> post(String path, {Object? body, bool auth = false, Map<String, String>? headers}) async =>
      {...body! as Map, 'id': '1'};
}

void main() {
  test('the country of an address goes to the API and comes back', () async {
    final sent = Address.fromJson({
      'id': '', 'label': 'Hotel', 'kind': 'other', 'street': 'Ocean Drive', 'number': '100', 'city': 'Miami Beach',
      'state': 'Florida', 'zip': '33139', 'lat': 25.7, 'lng': -80.1, 'country': 'US', //
    });
    final saved = await ApiAddressRepository(_EchoApi()).addAddress(sent);
    expect(saved.country, 'US');
    expect(saved.shortAddress, 'Ocean Drive, 100');
  });
}
