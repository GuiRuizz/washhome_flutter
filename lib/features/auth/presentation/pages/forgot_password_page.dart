import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_text_field.dart';
import '../../../../l10n/app_localizations.dart';

/// Step 1 e-mails a 6-digit code; step 2 uses it to set the new password.
class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  /// The API ignores requests made sooner.
  static const _resendSeconds = 60;

  final _emailForm = GlobalKey<FormState>();
  final _resetForm = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _code = TextEditingController();
  final _password = TextEditingController();
  Timer? _timer;
  int _wait = 0;
  bool _busy = false;
  bool _sent = false;
  bool _obscure = true;

  @override
  void dispose() {
    _timer?.cancel();
    _email.dispose();
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  void _startCooldown() {
    _timer?.cancel();
    _wait = _resendSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() => _wait--);
      if (_wait <= 0) timer.cancel();
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await action();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendCode() => _run(() async {
    final code = await ref.read(authRepositoryProvider).forgotPassword(_email.text);
    if (!mounted) return;
    setState(() {
      _sent = true;
      _code.text = code ?? '';
      _startCooldown();
    });
  });

  Future<void> _reset() async {
    if (!_resetForm.currentState!.validate()) return;
    await _run(() async {
      await ref
          .read(authRepositoryProvider)
          .resetPassword(email: _email.text, code: _code.text, newPassword: _password.text);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Senha alterada. Entre com a nova senha.')));
      context.go('/auth/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WHAppBar(title: 'Recuperar senha'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: _sent ? _resetStep(context) : _emailStep(context),
        ),
      ),
    );
  }

  Widget _emailStep(BuildContext context) {
    return Form(
      key: _emailForm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          Text('Esqueceu sua senha?', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Informe seu e-mail e enviaremos um código para redefinir a senha.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 32),
          WHTextField(
            label: AppLocalizations.of(context)!.email,
            hint: 'voce@email.com',
            prefixIcon: Icons.mail_outline,
            keyboardType: TextInputType.emailAddress,
            controller: _email,
            validator: Validators.email,
          ),
          const SizedBox(height: 24),
          WHButton(
            label: 'Enviar código',
            loading: _busy,
            onPressed: () {
              if (_emailForm.currentState!.validate()) _sendCode();
            },
          ),
        ],
      ),
    );
  }

  Widget _resetStep(BuildContext context) {
    return Form(
      key: _resetForm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 24),
          Text('Digite o código', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Se ${_email.text.trim()} tiver uma conta, o código chega em instantes. '
            'Confira também a caixa de spam.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 32),
          WHTextField(
            label: 'Código de 6 dígitos',
            hint: '000000',
            prefixIcon: Icons.pin_outlined,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(6),
            ],
            controller: _code,
            validator: (value) => value?.length == 6 ? null : 'Digite os 6 números do código',
          ),
          const SizedBox(height: 16),
          WHTextField(
            label: 'Nova senha',
            hint: '••••••',
            prefixIcon: Icons.lock_outline,
            controller: _password,
            obscureText: _obscure,
            validator: Validators.password,
            suffixIcon: IconButton(
              tooltip: _obscure ? 'Mostrar senha' : 'Ocultar senha',
              icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
              onPressed: () => setState(() => _obscure = !_obscure),
            ),
          ),
          const SizedBox(height: 24),
          WHButton(label: 'Redefinir senha', loading: _busy, onPressed: _reset),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: _busy ? null : () => setState(() => _sent = false),
                child: const Text('Usar outro e-mail'),
              ),
              TextButton(
                onPressed: _busy || _wait > 0 ? null : _sendCode,
                child: Text(_wait > 0 ? 'Reenviar código em ${_wait}s' : 'Reenviar código'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
