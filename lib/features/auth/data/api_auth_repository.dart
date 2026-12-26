import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/domain/entities/user.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/app_storage.dart';
import '../domain/repositories/auth_repository.dart';

class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this._api, this._storage);

  final ApiClient _api;
  final AppStorage _storage;

  @override
  Future<User?> currentUser() async {
    final cached = await _storage.getCurrentUser();
    final token = await _storage.getToken();
    if (token == null || token.isEmpty) return cached;
    try {
      final data = await _api.get('/users/me');
      final user = _userFromResponse(data);
      await _storage.setCurrentUser(user);
      return user;
    } catch (_) {
      return cached;
    }
  }

  @override
  Future<User> login({required String email, required String password}) async {
    final data = await _api.post(
      '/auth/login',
      body: {'email': email.trim(), 'password': password},
    );
    return _persistAuth(data);
  }

  @override
  Future<User> loginWithGoogle(String idToken) async {
    final data = await _api.post('/auth/google', body: {'idToken': idToken, 'role': 'customer'});
    return _persistAuth(data);
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    bool asWasher = false,
  }) async {
    final data = await _api.post(
      '/auth/register',
      body: {
        'name': name.trim(),
        'email': email.trim(),
        'phone': phone.trim(),
        'password': password,
        'role': asWasher ? 'provider' : 'customer',
      },
    );
    return _persistAuth(data);
  }

  @override
  Future<String?> forgotPassword(String email) async {
    final data = await _api.post('/auth/forgot-password', body: {'email': email.trim()});
    return data is Map ? data['resetCode'] as String? : null;
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    await _api.post(
      '/auth/reset-password',
      body: {'email': email.trim(), 'code': code, 'newPassword': newPassword},
    );
  }

  @override
  Future<User> updateProfile(User user, {XFile? photo}) async {
    // The photo has its own upload; photoUrl is not sent here (the API only
    // takes absolute URLs in it, and the stored one is an API path).
    var data = await _api.patch('/users/me', body: {'name': user.name, 'phone': user.phone});
    if (photo != null) {
      final form = FormData.fromMap({
        // XFile.fromData has an empty name on mobile, and the API only sees a part with a filename as a file.
        'photo': MultipartFile.fromBytes(await photo.readAsBytes(), filename: photo.name.isEmpty ? 'avatar.png' : photo.name),
      });
      data = await _api.upload('/users/me/photo', form, method: 'PUT');
    }
    final updated = _userFromResponse(data);
    await _storage.setCurrentUser(updated);
    return updated;
  }

  @override
  Future<void> logout() async {
    final refresh = await _storage.getRefreshToken();
    try {
      if (refresh != null && refresh.isNotEmpty) {
        await _api.post('/auth/logout', body: {'refreshToken': refresh}, auth: false);
      }
    } catch (_) {
      // Local logout should still clear the session.
    }
    await _storage.clearSession();
  }

  Future<User> _persistAuth(dynamic data) async {
    final map = (data as Map).cast<String, dynamic>();
    final user = _userFromResponse(map);
    final access = map['accessToken'] as String?;
    final refresh = map['refreshToken'] as String?;
    if (access != null) await _storage.setToken(access);
    if (refresh != null) await _storage.setRefreshToken(refresh);
    await _storage.setCurrentUser(user);
    return user;
  }

  User _userFromResponse(dynamic data) {
    final map = (data as Map).cast<String, dynamic>();
    final userMap = (map['user'] as Map?)?.cast<String, dynamic>() ?? map;
    return User(
      id: '${userMap['id'] ?? ''}',
      name: '${userMap['name'] ?? ''}',
      email: '${userMap['email'] ?? ''}',
      phone: '${userMap['phone'] ?? ''}',
      photoUrl: (userMap['photoUrl'] as String?)?.isEmpty == true
          ? null
          : userMap['photoUrl'] as String?,
      role: userMap['role'] as String? ?? 'customer',
      tutorialDone: userMap['tutorialDone'] == true,
    );
  }
}
