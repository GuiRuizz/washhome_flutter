import '../../../../core/domain/entities/user.dart';

abstract interface class AuthRepository {
  Future<User?> currentUser();
  Future<User> login({required String email, required String password});
  /// Customers only: the API rejects Washer and admin accounts.
  Future<User> loginWithGoogle(String idToken);
  Future<User> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    bool asWasher = false,
  });
  Future<void> forgotPassword(String email);
  Future<User> updateProfile(User user);
  Future<void> logout();
}
