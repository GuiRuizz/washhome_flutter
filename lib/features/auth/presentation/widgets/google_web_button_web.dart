import 'package:flutter/widgets.dart';
import 'package:google_sign_in_web/web_only.dart' as web;

/// Web: Google only allows its own rendered button (Google Identity Services);
/// the result arrives on GoogleSignIn.instance.authenticationEvents.
Widget googleWebButton({required bool dark}) => web.renderButton(
      configuration: web.GSIButtonConfiguration(
        theme: dark ? web.GSIButtonTheme.filledBlack : web.GSIButtonTheme.outline,
        size: web.GSIButtonSize.large,
        text: web.GSIButtonText.continueWith,
        shape: web.GSIButtonShape.rectangular,
        logoAlignment: web.GSIButtonLogoAlignment.center,
        locale: 'pt-BR',
      ),
    );
