class ApiConfig {
  const ApiConfig._();

  /// Base URL of the Wash Home Go API, e.g.
  /// `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080/api/v1`
  /// (10.0.2.2 is the host machine from the Android emulator).
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080/api/v1',
  );
}
