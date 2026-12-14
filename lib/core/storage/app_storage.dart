import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../domain/entities/enums.dart';
import '../domain/entities/user.dart';

/// Local storage abstraction used by mock repositories and preferences.
class AppStorage {
  AppStorage({SharedPreferences? preferences, FlutterSecureStorage? secureStorage})
      // ignore: prefer_initializing_formals
      : _preferences = preferences,
        _secure = secureStorage ?? const FlutterSecureStorage();

  final SharedPreferences? _preferences;
  final FlutterSecureStorage _secure;

  static const _onboardingKey = 'onboarding_seen';
  static const _themeKey = 'theme_preference';
  static const _notificationsKey = 'notifications_enabled';
  static const _userKey = 'current_user';
  static const _tokenKey = 'auth_token';
  static const _refreshTokenKey = 'refresh_token';

  Future<SharedPreferences> get prefs async =>
      _preferences ?? await SharedPreferences.getInstance();

  Future<bool> isOnboardingSeen() async => (await prefs).getBool(_onboardingKey) ?? false;

  Future<void> setOnboardingSeen() async => (await prefs).setBool(_onboardingKey, true);

  Future<ThemePreference> getThemePreference() async {
    final value = (await prefs).getString(_themeKey) ?? 'system';
    return ThemePreference.values.firstWhere(
      (e) => e.value == value,
      orElse: () => ThemePreference.system,
    );
  }

  Future<void> setThemePreference(ThemePreference preference) async =>
      (await prefs).setString(_themeKey, preference.value);

  Future<bool> getNotificationsEnabled() async =>
      (await prefs).getBool(_notificationsKey) ?? true;

  Future<void> setNotificationsEnabled(bool enabled) async =>
      (await prefs).setBool(_notificationsKey, enabled);

  Future<User?> getCurrentUser() async {
    final raw = (await prefs).getString(_userKey);
    if (raw == null) return null;
    try {
      return User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  Future<void> setCurrentUser(User? user) async {
    final p = await prefs;
    if (user == null) {
      await p.remove(_userKey);
    } else {
      await p.setString(_userKey, jsonEncode(user.toJson()));
    }
  }

  Future<String?> getToken() => _secure.read(key: _tokenKey);

  Future<void> setToken(String? token) async {
    if (token == null) {
      await _secure.delete(key: _tokenKey);
    } else {
      await _secure.write(key: _tokenKey, value: token);
    }
  }

  Future<String?> getRefreshToken() => _secure.read(key: _refreshTokenKey);

  Future<void> setRefreshToken(String? token) async {
    if (token == null) {
      await _secure.delete(key: _refreshTokenKey);
    } else {
      await _secure.write(key: _refreshTokenKey, value: token);
    }
  }

  Future<void> clearSession() async {
    await setCurrentUser(null);
    await setToken(null);
    await setRefreshToken(null);
  }
}
