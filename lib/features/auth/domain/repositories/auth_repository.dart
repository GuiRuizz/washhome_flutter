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
  Future<void> forgotPassword(String email);
  /// Saves name and phone; [photo], when given, replaces the profile photo.
  Future<User> updateProfile(User user, {XFile? photo});
  Future<void> logout();
}
