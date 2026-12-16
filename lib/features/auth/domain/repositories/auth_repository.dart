import 'package:image_picker/image_picker.dart';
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
  /// E-mails a 6-digit code. Returns it only when a local API has no e-mail
  /// provider, for testing.
  Future<String?> forgotPassword(String email);
  Future<void> resetPassword({required String email, required String code, required String newPassword});
  /// Saves name and phone; [photo], when given, replaces the profile photo.
  Future<User> updateProfile(User user, {XFile? photo});
  Future<void> logout();
}
