class ApiConfig {
  const ApiConfig._();

  /// Base URL of the Wash Home Go API.
  ///
  /// Example:
  /// `flutter run --dart-define=API_BASE_URL=http://localhost:8080/api/v1`
  static const String baseUrl = String.fromEnvironment('API_BASE_URL');

  static bool get enabled => baseUrl.isNotEmpty;
}
