import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Optional environment configuration (no secrets in source code).
  const apiBaseUrl = String.fromEnvironment('API_BASE_URL');
  if (apiBaseUrl.isNotEmpty) {
    // Reserved for the future real backend implementation.
    debugPrint('API_BASE_URL configured');
  }

  runApp(const ProviderScope(child: WashHomeApp()));
}
