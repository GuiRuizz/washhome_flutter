import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/entities/order.dart';
import '../../../core/providers.dart';
import '../domain/washer_models.dart';

final washerProfileProvider = FutureProvider.autoDispose<WasherProfile>(
  (ref) => ref.read(washerRepositoryProvider).profile(),
);

final earningsProvider = FutureProvider.autoDispose<Earnings>(
  (ref) => ref.read(washerRepositoryProvider).earnings(),
);

final walletProvider = FutureProvider.autoDispose<WalletSummary>(
  (ref) => ref.read(washerRepositoryProvider).wallet(),
);

final goalsProvider = FutureProvider.autoDispose<ProviderGoals>(
  (ref) => ref.read(washerRepositoryProvider).goals(),
);

/// The Washer's own orders, refreshed every 15 s while on screen.
final washerJobsProvider = StreamProvider.autoDispose<List<Order>>((ref) async* {
  final repo = ref.read(washerRepositoryProvider);
  while (true) {
    yield await repo.jobs();
    await Future<void>.delayed(const Duration(seconds: 15));
  }
});

/// Open orders a Washer can accept, refreshed every 10 s while on screen.
final availableJobsProvider = StreamProvider.autoDispose<List<Order>>((ref) async* {
  final repo = ref.read(washerRepositoryProvider);
  while (true) {
    yield await repo.availableJobs();
    await Future<void>.delayed(const Duration(seconds: 10));
  }
});

/// After any Washer action: refresh the area and the cached orders.
void refreshWasher(WidgetRef ref, [String? orderId]) {
  ref
    ..invalidate(washerProfileProvider)
    ..invalidate(earningsProvider)
    ..invalidate(walletProvider)
    ..invalidate(goalsProvider)
    ..invalidate(washerJobsProvider)
    ..invalidate(availableJobsProvider);
  if (orderId != null) ref.read(orderRepositoryProvider).getOrder(orderId);
}
