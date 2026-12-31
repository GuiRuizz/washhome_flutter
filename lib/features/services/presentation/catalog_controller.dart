import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/repositories/service_repository.dart';
import '../../../core/providers.dart';

/// Prices change at any time in the admin page: load them again whenever the
/// app comes back to the foreground.
void refetchOnResume(Ref ref) {
  final listener = AppLifecycleListener(onResume: ref.invalidateSelf);
  ref.onDispose(listener.dispose);
}

/// The catalog of a country; dropped with the screen, so opening it again
/// brings the current prices.
final catalogProvider = FutureProvider.autoDispose.family<ServiceCatalog, String>((ref, country) {
  refetchOnResume(ref);
  return ref.read(serviceRepositoryProvider).getCatalog(country);
});

final countriesProvider = FutureProvider.autoDispose<List<String>>((ref) {
  refetchOnResume(ref);
  return ref.read(serviceRepositoryProvider).getCountries();
});
