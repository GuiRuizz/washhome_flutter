import 'dart:math';

import 'package:dio/dio.dart';

import '../errors/app_exception.dart';
import '../storage/app_storage.dart';
import 'api_config.dart';

class ApiClient {
  ApiClient(this._storage, {Dio? dio}) : _dio = dio ?? _buildDio();

  final AppStorage _storage;
  final Dio _dio;

  static Dio _buildDio() {
    final baseUrl = ApiConfig.baseUrl.endsWith('/')
        ? ApiConfig.baseUrl.substring(0, ApiConfig.baseUrl.length - 1)
        : ApiConfig.baseUrl;
    return Dio(
      BaseOptions(
        baseUrl: baseUrl,
        headers: const {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          // The API applies the app's feature flags to these requests.
          'X-Client-Platform': 'app',
        },
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
      ),
    );
  }

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? query,
    bool auth = true,
  }) {
    return _request('GET', path, query: query, auth: auth);
  }

  Future<dynamic> post(
    String path, {
    Object? body,
    bool auth = false,
    Map<String, String>? headers,
  }) {
    return _request('POST', path, body: body, auth: auth, headers: headers);
  }

  Future<dynamic> put(String path, {Object? body, bool auth = true}) {
    return _request('PUT', path, body: body, auth: auth);
  }

  Future<dynamic> patch(String path, {Object? body, bool auth = true}) {
    return _request('PATCH', path, body: body, auth: auth);
  }

  Future<dynamic> delete(String path, {bool auth = true}) {
    return _request('DELETE', path, auth: auth);
  }

  /// Multipart upload (photos). The profile photo is a PUT.
  Future<dynamic> upload(String path, FormData form, {String method = 'POST'}) {
    return _request(method, path, body: form);
  }

  /// Random key for the Idempotency-Key header: one key per user action, so a
  /// retried request is applied once.
  static String idempotencyKey() {
    final random = Random.secure();
    return List.generate(16, (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0')).join();
  }

  /// Absolute URL for an API media path such as `orders/WH-1/photos/:id`.
  String mediaUrl(String path) =>
      path.startsWith('http') ? path : '${_dio.options.baseUrl}/${path.replaceFirst(RegExp('^/+'), '')}';

  /// Headers to load protected media (e.g. Image.network).
  Future<Map<String, String>> authHeaders() async {
    final token = await _storage.getToken();
    return token == null || token.isEmpty ? const {} : {'Authorization': 'Bearer $token'};
  }

  Future<dynamic> _request(
    String method,
    String path, {
    Object? body,
    Map<String, dynamic>? query,
    bool auth = true,
    bool retried = false,
    Map<String, String>? headers,
  }) async {
    final sent = <String, dynamic>{...?headers};
    if (auth) {
      final token = await _storage.getToken();
      if (token != null && token.isNotEmpty) {
        sent['Authorization'] = 'Bearer $token';
      }
    }

    try {
      final response = await _dio.request<dynamic>(
        path,
        data: body,
        queryParameters: _cleanQuery(query),
        options: Options(method: method, headers: sent),
      );
      return _unwrap(response);
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 && auth && !retried) {
        final refreshed = await _tryRefresh();
        if (refreshed) {
          return _request(
            method,
            path,
            // A sent FormData can't be sent again.
            body: body is FormData ? body.clone() : body,
            query: query,
            auth: auth,
            retried: true,
            headers: headers,
          );
        }
      }
      throw _mapDioError(e);
    }
  }

  Map<String, dynamic>? _cleanQuery(Map<String, dynamic>? query) {
    if (query == null || query.isEmpty) return null;
    return {
      for (final entry in query.entries)
        if (entry.value != null) entry.key: entry.value,
    };
  }

  dynamic _unwrap(Response<dynamic> response) {
    final status = response.statusCode ?? 0;
    final data = response.data;

    if (status == 204 || data == null || (data is String && data.isEmpty)) {
      return null;
    }

    if (data is Map && data.containsKey('data')) {
      return data['data'];
    }
    return data;
  }

  Future<bool> _tryRefresh() async {
    final refreshToken = await _storage.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) return false;
    try {
      final response = await _dio.post<dynamic>(
        '/auth/refresh',
        data: {'refreshToken': refreshToken},
        options: Options(
          headers: const {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        ),
      );

      final decoded = response.data;
      if (decoded is! Map) return false;
      final map = decoded.cast<String, dynamic>();
      final payload =
          (map['data'] as Map?)?.cast<String, dynamic>() ?? map;
      final access = payload['accessToken'] as String?;
      final refresh = payload['refreshToken'] as String?;
      if (access == null || access.isEmpty) return false;
      await _storage.setToken(access);
      if (refresh != null && refresh.isNotEmpty) {
        await _storage.setRefreshToken(refresh);
      }
      return true;
    } catch (_) {
      await _storage.clearSession();
      return false;
    }
  }

  AppException _mapDioError(DioException e) {
    final response = e.response;
    final data = response?.data;

    if (data is Map) {
      final map = data.cast<String, dynamic>();
      final error = map['error'];
      if (error is Map) {
        final message = error['message'] as String?;
        if (message != null && message.isNotEmpty) {
          return response?.statusCode == 404 ? NotFoundException(message)
              : AppException(message, code: error['code'] as String?);
        }
      }
      final message = map['message'] as String?;
      if (message != null && message.isNotEmpty) return AppException(message);
    }

    final status = response?.statusCode;
    if (status != null) {
      return switch (status) {
        400 => const AppException('Requisição inválida.'),
        401 => const AppException('Sua sessão expirou. Entre novamente.'),
        403 => const AppException('Você não tem permissão para isso.'),
        404 => const AppException('Não encontrado.'),
        409 => const AppException('Este registro já existe.'),
        422 => const AppException('Dados inválidos. Verifique os campos.'),
        >= 500 => const AppException('Servidor indisponível. Tente novamente.'),
        _ => AppException('Erro de rede ($status).'),
      };
    }

    return switch (e.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const AppException('Tempo de conexão esgotado. Tente novamente.'),
      DioExceptionType.connectionError =>
        const AppException('Não foi possível conectar ao servidor.'),
      DioExceptionType.cancel =>
        const AppException('Requisição cancelada.'),
      _ => const AppException('Erro de rede. Verifique sua conexão.'),
    };
  }
}
