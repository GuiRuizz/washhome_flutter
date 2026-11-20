import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers.dart';

final onboardingControllerProvider =
    AsyncNotifierProvider<OnboardingController, bool>(OnboardingController.new);

class OnboardingController extends AsyncNotifier<bool> {
  @override
  Future<bool> build() => ref.read(appStorageProvider).isOnboardingSeen();

  Future<void> complete() async {
    await ref.read(appStorageProvider).setOnboardingSeen();
    state = const AsyncData(true);
  }
}
