import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/features/feature_flags.dart';
import 'package:washhome_flutter/core/network/api_client.dart';
import 'package:washhome_flutter/core/providers.dart';
import 'package:washhome_flutter/features/home/presentation/widgets/main_shell.dart';

class _FakeApi implements ApiClient {
  _FakeApi(this.answer);
  final Object? Function() answer;
  final queries = <Map<String, dynamic>?>[];

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? query, bool auth = true}) async {
    expect(path, '/features');
    expect(auth, isFalse);
    queries.add(query);
    return answer();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<ProviderContainer> _load(_FakeApi api) async {
  final container = ProviderContainer(overrides: [apiClientProvider.overrideWithValue(api)]);
  addTearDown(container.dispose);
  await container.read(featureFlagsProvider.future);
  return container;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('reads the app flags; unlisted features stay on', () async {
    final api = _FakeApi(() => {'store': false, 'booking': true});
    final container = await _load(api);
    expect(api.queries.single, {'platform': 'app'});
    expect(container.read(featureOnProvider(Feature.store)), isFalse);
    expect(container.read(featureOnProvider(Feature.booking)), isTrue);
    expect(container.read(featureOnProvider(Feature.coupons)), isTrue);
  });

  test('keeps every feature on when the API fails', () async {
    final container = await _load(_FakeApi(() => throw Exception('offline')));
    for (final f in Feature.values) {
      expect(container.read(featureOnProvider(f)), isTrue, reason: f.key);
    }
  });

  test('sends switched-off pages elsewhere', () {
    bool on(Feature f) => f != Feature.store && f != Feature.tracking && f != Feature.passwordReset;
    expect(featureRedirect('/store', on, '/home'), '/home');
    expect(featureRedirect('/store/products/x', on, '/home'), '/home');
    expect(featureRedirect('/tracking/WH-1', on, '/home'), '/orders/WH-1');
    expect(featureRedirect('/auth/forgot', on, '/auth/login'), '/auth/login');
    expect(featureRedirect('/booking', on, '/home'), isNull);
    expect(featureRedirect('/booking', (f) => f != Feature.booking, '/home'), '/home');
    expect(featureRedirect('/booking/success/WH-1', (f) => false, '/home'), isNull);
  });

  test('drops the store tab when the store is off', () {
    final labels = MainShell.tabsFor(washer: false, store: false).map((t) => t.label);
    expect(labels, ['Início', 'Pedidos', 'Perfil']);
    expect(MainShell.tabsFor(washer: true).map((t) => t.label), contains('Loja'));
  });
}
