import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/network/api_config.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_button.dart';
import '../auth_controller.dart';
import 'google_web_button_stub.dart' if (dart.library.js_interop) 'google_web_button_web.dart';

/// Google OAuth client ID (the "Web application" one, also listed in the
/// API's GOOGLE_CLIENT_IDS). Without it the Google option is hidden, as on
/// the web. Android/iOS use it as serverClientId so the ID token's audience
/// is this client.
final googleClientId = ApiConfig.googleClientId;

Future<void>? _initialized;
Future<void> _initGoogle() => _initialized ??= GoogleSignIn.instance.initialize(
      clientId: kIsWeb ? googleClientId : null,
      serverClientId: kIsWeb ? null : googleClientId,
    );

/// "ou" divider + "Continuar com Google". Customers only: the API rejects
/// Washer accounts, so the button never asks for another role.
class GoogleSignInSection extends ConsumerStatefulWidget {
  const GoogleSignInSection({super.key});

  @override
  ConsumerState<GoogleSignInSection> createState() => _GoogleSignInSectionState();
}

class _GoogleSignInSectionState extends ConsumerState<GoogleSignInSection> {
  StreamSubscription<GoogleSignInAuthenticationEvent>? _events;
  bool _ready = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (googleClientId.isEmpty) return;
    _initGoogle().then((_) {
      if (!mounted) return;
      _events = GoogleSignIn.instance.authenticationEvents.listen(_onEvent, onError: _onError);
      setState(() => _ready = true);
    }, onError: (Object _) {
      if (mounted) setState(() => _error = 'Não foi possível carregar o login com Google.');
    });
  }

  @override
  void dispose() {
    _events?.cancel();
    super.dispose();
  }

  Future<void> _onEvent(GoogleSignInAuthenticationEvent event) async {
    if (event is! GoogleSignInAuthenticationEventSignIn) return;
    final idToken = event.user.authentication.idToken;
    if (idToken == null) return _onError('Google não devolveu a identificação da conta.');
    setState(() {
      _busy = true;
      _error = null;
    });
    // API errors (e.g. a Washer account) reach the page's auth listener.
    await ref.read(authControllerProvider.notifier).loginWithGoogle(idToken);
    if (mounted) setState(() => _busy = false);
  }

  void _onError(Object error) {
    if (!mounted) return;
    final canceled = error is GoogleSignInException && error.code == GoogleSignInExceptionCode.canceled;
    setState(() {
      _busy = false;
      _error = canceled ? null : 'Não foi possível entrar com Google. Tente novamente.';
    });
  }

  Future<void> _authenticate() async {
    setState(() => _error = null);
    try {
      await GoogleSignIn.instance.authenticate(); // the account arrives on authenticationEvents
    } catch (e) {
      _onError(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (googleClientId.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Divider(color: theme.dividerColor)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('ou', style: theme.textTheme.bodySmall),
            ),
            Expanded(child: Divider(color: theme.dividerColor)),
          ],
        ),
        const SizedBox(height: 16),
        if (!_ready && _error == null)
          const SizedBox(height: 48, child: Center(child: CircularProgressIndicator()))
        else if (_ready && kIsWeb)
          SizedBox(height: 48, child: Center(child: googleWebButton(dark: dark)))
        else if (_ready)
          WHButton(
            label: 'Continuar com Google',
            style: WHButtonStyle.secondary,
            icon: Text('G', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
            loading: _busy,
            onPressed: _authenticate,
          ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(
            _error!,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error),
          ),
        ],
        const SizedBox(height: 12),
        Text(
          'O acesso com Google é para clientes. Washers entram com e-mail e senha.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
