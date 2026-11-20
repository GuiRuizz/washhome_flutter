import 'dart:convert';
import '../../../../core/domain/entities/user.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/storage/app_storage.dart';
import '../domain/repositories/auth_repository.dart';

class MockAuthRepository implements AuthRepository {
  MockAuthRepository(this._storage);

  final AppStorage _storage;
  final Map<String, User> _users = {};
  final Map<String, String> _passwords = {};

  static const demoEmail = 'demo@washhome.com';
  static const demoPassword = '123456';

  bool _seeded = false;

  void _seed() {
    if (_seeded) return;
    _seeded = true;
    const demo = User(
      id: 'user-demo',
      name: 'Marina Almeida',
      email: demoEmail,
      phone: '(11) 98888-7777',
    );
    _users[demo.email] = demo;
    _passwords[demo.email] = demoPassword;
  }

  @override
  Future<User?> currentUser() async {
    _seed();
    return _storage.getCurrentUser();
  }

  @override
  Future<User> login({required String email, required String password}) async {
    _seed();
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final key = email.trim().toLowerCase();
    final user = _users[key];
    if (user == null || _passwords[key] != password) {
      throw const AppException('E-mail ou senha incorretos');
    }
    await _storage.setCurrentUser(user);
    await _storage.setToken('mock-token-${user.id}');
    return user;
  }

  @override
  Future<User> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    _seed();
    await Future<void>.delayed(const Duration(milliseconds: 700));
    final key = email.trim().toLowerCase();
    if (_users.containsKey(key)) {
      throw const AppException('Já existe uma conta com este e-mail');
    }
    final user = User(
      id: 'user-${DateTime.now().microsecondsSinceEpoch}',
      name: name.trim(),
      email: key,
      phone: phone,
    );
    _users[key] = user;
    _passwords[key] = password;
    await _storage.setCurrentUser(user);
    await _storage.setToken('mock-token-${user.id}');
    return user;
  }

  @override
  Future<void> forgotPassword(String email) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      throw const AppException('Informe um e-mail válido');
    }
  }

  @override
  Future<User> updateProfile(User user) async {
    _users[user.email.toLowerCase()] = user;
    await _storage.setCurrentUser(user);
    return user;
  }

  @override
  Future<void> logout() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await _storage.clearSession();
  }

  /// Serializes the user for tests/debugging without exposing the password.
  String debugUserJson(User user) => jsonEncode(user.toJson());
}
