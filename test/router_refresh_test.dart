import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:washhome_flutter/core/router/app_router.dart';
import 'package:washhome_flutter/features/splash/presentation/splash_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('router is notified when the splash animation finishes', () {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final refresh = container.read(routerRefreshProvider);
    var notifications = 0;
    refresh.addListener(() => notifications++);

    final before = notifications;
    container.read(splashControllerProvider.notifier).finish();

    expect(container.read(splashControllerProvider), isTrue);
    expect(notifications, greaterThan(before));
  });
}
