import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Values from the `.env` asset, loaded in `main()`.
class ApiConfig {
  const ApiConfig._();

  /// Base URL of the Wash Home Go API. On the Android emulator use
  /// `http://10.0.2.2:8080/api/v1` (10.0.2.2 is the host machine).
  static String get baseUrl {
    final url = _read('API_BASE_URL');
    return url.isEmpty ? 'http://localhost:8080/api/v1' : url;
  }

  /// Google OAuth client ID (the "Web application" one); empty when not set.
  static String get googleClientId => _read('GOOGLE_CLIENT_ID');

  // Tests don't run main(), so dotenv may not be loaded.
  static String _read(String key) => dotenv.isInitialized ? dotenv.env[key] ?? '' : '';
}
