import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:washhome_flutter/core/widgets/wh_button.dart';
import 'package:washhome_flutter/features/auth/presentation/pages/login_page.dart';
import 'package:washhome_flutter/features/booking/presentation/pages/booking_page.dart';
import 'package:washhome_flutter/l10n/app_localizations.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('WHButton renders its label', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: WHButton(label: 'Continuar'))),
    );
    expect(find.text('Continuar'), findsOneWidget);
  });

  testWidgets('LoginPage shows email and password fields', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('pt', 'BR'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: const LoginPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('E-mail'), findsOneWidget);
    expect(find.text('Senha'), findsOneWidget);
    expect(find.text('Entrar'), findsWidgets);
  });

  testWidgets('Booking starts on vehicle step and validates empty selection',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: BookingPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Qual veículo será lavado?'), findsOneWidget);
    expect(find.text('Etapa 1 de 5'), findsOneWidget);

    await tester.tap(find.text('Continuar'));
    await tester.pumpAndSettle();

    expect(
      find.text('Selecione uma opção para continuar'),
      findsOneWidget,
    );
  });
}
