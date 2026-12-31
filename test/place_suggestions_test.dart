import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/network/api_client.dart';
import 'package:washhome_flutter/core/providers.dart';
import 'package:washhome_flutter/core/storage/app_storage.dart';
import 'package:washhome_flutter/features/addresses/presentation/pages/address_form_page.dart';

class _FakeApi extends ApiClient {
  _FakeApi() : super(AppStorage());

  final asked = <Map<String, dynamic>>[];

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? query, bool auth = true}) async {
    if (path == '/addresses') return [];
    if (path == '/countries') return [{'code': 'BR', 'currency': 'BRL'}, {'code': 'JP', 'currency': 'JPY'}];
    if (path == '/places') {
      asked.add(query!);
      return [{'id': 'zip', 'text': '150-0043 Shibuya'}];
    }
    return {
      'street': '', 'number': '', 'district': '', 'city': 'Shibuya', 'state': 'Tokyo', 'zip': '150-0043', //
      'lat': 35.6, 'lng': 139.7,
    };
  }
}

void main() {
  testWidgets('a postal code abroad fills the city and the state', (tester) async {
    tester.view.physicalSize = const Size(1000, 4000);
    addTearDown(tester.view.resetPhysicalSize);
    final api = _FakeApi();
    await tester.pumpWidget(ProviderScope(
      overrides: [apiClientProvider.overrideWithValue(api)],
      child: const MaterialApp(home: AddressFormPage()),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Brasil'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Japão').last);
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(1), '1500043');
    await tester.pump(); // the search waits from this frame on
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect((api.asked.single['country'], api.asked.single['kind']), ('JP', 'postal_code'));

    await tester.tap(find.text('150-0043 Shibuya'));
    await tester.pumpAndSettle();
    for (final text in ['150-0043', 'Shibuya', 'Tokyo']) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.text('Google Maps'), findsNothing);
    expect(api.asked, hasLength(1), reason: 'filling the fields must not search again');
  });
}
