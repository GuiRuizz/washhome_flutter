import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers.dart';

/// Features an administrator can switch off for the app (see the admin panel
/// on the website, "Recursos"). The API refuses the switched-off ones; the app
/// hides their entry points.
enum Feature {
  booking('booking'),
  store('store'),
  coupons('coupons'),
  reviews('reviews'),
  tracking('tracking'),
  service3d('service_3d'),
  googleLogin('google_login'),
  passwordReset('password_reset'),
  walletPayouts('wallet_payouts'),
  detail('detail');

  const Feature(this.key);
  final String key;
}

/// Flags of the app, loaded at start and again whenever the app comes back to
/// the foreground. Without an answer every feature stays on.
final featureFlagsProvider = FutureProvider<Map<String, bool>>((ref) async {
  final listener = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(listener.dispose);
  try {
    final data = await ref
        .read(apiClientProvider)
        .get('/features', query: {'platform': 'app'}, auth: false);
    return {
      for (final entry in (data as Map).entries)
        if (entry.value is bool) entry.key.toString(): entry.value as bool,
    };
  } catch (_) {
    return const {};
  }
});

/// Whether [feature] is on. A feature the API did not list counts as on.
final featureOnProvider = Provider.family<bool, Feature>(
  (ref, feature) => ref.watch(featureFlagsProvider).value?[feature.key] != false,
);

/// The page a switched-off feature leaves to, or null while it is on.
String? featureRedirect(String location, bool Function(Feature) on, String home) {
  if (location.startsWith('/store') && !on(Feature.store)) return home;
  if (location == '/booking' && !on(Feature.booking)) return home;
  if (location == '/washer/shop' && !on(Feature.detail)) return home;
  if (location.startsWith('/tracking/') && !on(Feature.tracking)) {
    return '/orders/${location.substring('/tracking/'.length)}';
  }
  if (location == '/auth/forgot' && !on(Feature.passwordReset)) return '/auth/login';
  return null;
}
