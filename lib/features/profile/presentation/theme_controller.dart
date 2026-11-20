import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/entities/enums.dart';
import '../../../core/providers.dart';

final themeControllerProvider =
    AsyncNotifierProvider<ThemeController, ThemePreference>(ThemeController.new);

class ThemeController extends AsyncNotifier<ThemePreference> {
  @override
  Future<ThemePreference> build() =>
      ref.read(appStorageProvider).getThemePreference();

  Future<void> setPreference(ThemePreference preference) async {
    await ref.read(appStorageProvider).setThemePreference(preference);
    state = AsyncData(preference);
  }
}
