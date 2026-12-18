import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/utils/masks.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_text_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../auth_controller.dart';
import '../widgets/google_sign_in_section.dart';
import '../../../../core/features/feature_flags.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool _asWasher = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await ref.read(authControllerProvider.notifier).register(
          name: _name.text,
          email: _email.text,
          phone: _phone.text,
          password: _password.text,
          asWasher: _asWasher,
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
      appBar: const WHAppBar(title: 'Criar conta'),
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
                    Text('Crie sua conta', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text(
                      'Leva menos de um minuto.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 28),
                    WHTextField(
                      label: l10n.name,
                      hint: 'Seu nome completo',
                      controller: _name,
                      validator: Validators.name,
                      textCapitalization: TextCapitalization.words,
                    ),
                    const SizedBox(height: 16),
                    WHTextField(
                      label: l10n.email,
                      hint: 'voce@email.com',
                      keyboardType: TextInputType.emailAddress,
                      controller: _email,
                      validator: Validators.email,
                    ),
                    const SizedBox(height: 16),
                    WHTextField(
                      label: l10n.phone,
                      hint: '(11) 99999-9999',
                      keyboardType: TextInputType.phone,
                      controller: _phone,
                      inputFormatters: [Masks.phone],
                      validator: Validators.phone,
                    ),
                    const SizedBox(height: 16),
                    WHTextField(
                      label: l10n.password,
                      hint: 'Mínimo de 6 caracteres',
                      controller: _password,
                      obscureText: true,
                      validator: Validators.password,
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      value: _asWasher,
                      onChanged: (v) => setState(() => _asWasher = v),
                      title: const Text('Quero ser Washer'),
                      subtitle: const Text('Lavo carros e quero receber pedidos'),
                      contentPadding: EdgeInsets.zero,
                    ),
                    const SizedBox(height: 16),
                    WHButton(
                      label: l10n.register,
                      onPressed: _submit,
                      loading: auth.isLoading,
                    ),
                    if (ref.watch(featureOnProvider(Feature.googleLogin))) ...[
                      const SizedBox(height: 28),
                      const GoogleSignInSection(),
                    ],
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Já tem conta?', style: Theme.of(context).textTheme.bodySmall),
                        TextButton(
                          onPressed: () => context.go('/auth/login'),
                          child: Text(l10n.login),
                        ),
                      ],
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
