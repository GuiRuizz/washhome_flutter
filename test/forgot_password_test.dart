import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:washhome_flutter/core/providers.dart';
import 'package:washhome_flutter/features/auth/domain/repositories/auth_repository.dart';
import 'package:washhome_flutter/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:washhome_flutter/l10n/app_localizations.dart';

class _FakeAuth implements AuthRepository {
  final sent = <String>[];
  Map<String, String>? reset;

  @override
  Future<String?> forgotPassword(String email) async {
    sent.add(email);
    return null;
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String code,
    required String newPassword,
  }) async {
    if (code != '123456') throw Exception('código inválido ou expirado');
    reset = {'email': email, 'code': code, 'newPassword': newPassword};
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('recovers the password with the e-mailed code', (tester) async {
    final auth = _FakeAuth();
    final router = GoRouter(
      initialLocation: '/auth/forgot',
      routes: [
        GoRoute(path: '/auth/forgot', builder: (_, _) => const ForgotPasswordPage()),
        GoRoute(path: '/auth/login', builder: (_, _) => const Scaffold(body: Text('login'))),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(auth)],
        child: MaterialApp.router(
          routerConfig: router,
          locale: const Locale('pt', 'BR'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), 'ana@example.com');
    await tester.tap(find.text('Enviar código'));
    await tester.pump();
    await tester.pump();
    expect(auth.sent, ['ana@example.com']);

    // A new code can only be requested after the cooldown.
    await tester.tap(find.textContaining('Reenviar código em'));
    await tester.pump();
    expect(auth.sent.length, 1);
    await tester.pump(const Duration(seconds: 30));
    for (var i = 0; i < 31; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.tap(find.text('Reenviar código'));
    await tester.pump();
    expect(auth.sent.length, 2);

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.first, '12ab3');
    await tester.enterText(fields.last, 'novasenha');
    await tester.tap(find.text('Redefinir senha'));
    await tester.pump();
    expect(find.text('Digite os 6 números do código'), findsOneWidget);

    await tester.enterText(fields.first, '999999');
    await tester.tap(find.text('Redefinir senha'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('código inválido ou expirado'), findsOneWidget);
    expect(auth.reset, isNull);

    await tester.enterText(fields.first, '123456');
    await tester.tap(find.text('Redefinir senha'));
    await tester.pumpAndSettle();
    expect(auth.reset, {'email': 'ana@example.com', 'code': '123456', 'newPassword': 'novasenha'});
    expect(find.text('login'), findsOneWidget);
  });
}
