import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/domain/entities/user.dart';
import '../../../../core/providers.dart';

final authControllerProvider =
    AsyncNotifierProvider<AuthController, User?>(AuthController.new);

class AuthController extends AsyncNotifier<User?> {
  @override
  Future<User?> build() => ref.read(authRepositoryProvider).currentUser();

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).login(email: email, password: password),
    );
  }

  Future<void> loginWithGoogle(String idToken) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(authRepositoryProvider).loginWithGoogle(idToken));
  }

  Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    bool asWasher = false,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).register(
            name: name,
            email: email,
            phone: phone,
            password: password,
            asWasher: asWasher,
          ),
    );
  }

  Future<void> logout() async {
    await ref.read(authRepositoryProvider).logout();
    state = const AsyncData(null);
  }

  /// Throws on failure and keeps the signed-in user, so a failed save never
  /// signs the user out.
  Future<void> updateProfile(User user, {XFile? photo}) async {
    state = AsyncData(await ref.read(authRepositoryProvider).updateProfile(user, photo: photo));
  }
}
