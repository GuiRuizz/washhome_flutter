import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

final notificationsControllerProvider =
    AsyncNotifierProvider<NotificationsController, bool>(NotificationsController.new);

class NotificationsController extends AsyncNotifier<bool> {
  @override
  Future<bool> build() => ref.read(appStorageProvider).getNotificationsEnabled();

  Future<void> setEnabled(bool enabled) async {
    await ref.read(appStorageProvider).setNotificationsEnabled(enabled);
    state = AsyncData(enabled);
  }
}
