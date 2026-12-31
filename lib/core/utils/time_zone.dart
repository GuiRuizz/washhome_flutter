import 'package:flutter_timezone/flutter_timezone.dart';

/// The device's IANA zone ("America/New_York"), so hours are the ones of who
/// orders. Null (unknown or just an offset) lets the API use its default.
Future<String?> deviceTimeZone() async {
  try {
    final zone = (await FlutterTimezone.getLocalTimezone()).identifier;
    return zone.contains('/') ? zone : null;
  } catch (_) {
    return null;
  }
}
