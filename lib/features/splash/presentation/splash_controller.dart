import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Keeps the splash visible until the intro animation finishes.
final splashControllerProvider = NotifierProvider<SplashController, bool>(
  SplashController.new,
);

class SplashController extends Notifier<bool> {
  @override
  bool build() => false;

  void finish() {
    if (!state) state = true;
  }
}
