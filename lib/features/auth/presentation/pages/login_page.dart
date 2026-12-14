import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_logo.dart';
import '../../../../core/widgets/wh_text_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../widgets/auth_social_buttons.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authControllerProvider.notifier).login(
          email: _email.text,
          password: _password.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final auth = ref.watch(authControllerProvider);

    ref.listen(authControllerProvider, (previous, next) {
      if (next.hasError && previous?.isLoading != true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.error.toString())),
        );
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const WHLogo(),
                    const SizedBox(height: 40),
                    Text('Bem-vindo de volta', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text(
                      'Entre para agendar e acompanhar suas lavagens.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 15),
                    ),
                    const SizedBox(height: 32),
                    WHTextField(
                      label: l10n.email,
                      hint: 'voce@email.com',
                      prefixIcon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      controller: _email,
                      validator: Validators.email,
                    ),
                    const SizedBox(height: 16),
                    WHTextField(
                      label: l10n.password,
                      hint: '••••••',
                      prefixIcon: Icons.lock_outline,
                      controller: _password,
                      obscureText: _obscure,
                      validator: Validators.password,
                      suffixIcon: Semantics(
                        button: true,
                        label: _obscure ? 'Mostrar senha' : 'Ocultar senha',
                        child: IconButton(
                          icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => context.go('/auth/forgot'),
                        child: Text(l10n.forgotPassword),
                      ),
                    ),
                    const SizedBox(height: 8),
                    WHButton(
                      label: l10n.login,
                      onPressed: _submit,
                      loading: auth.isLoading,
                    ),
                    const SizedBox(height: 28),
                    const AuthSocialButtons(),
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Ainda não tem conta?',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        TextButton(
                          onPressed: () => context.go('/auth/register'),
                          child: Text(l10n.register),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Demo: demo@washhome.com / 123456',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.primaryOn(context),
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
