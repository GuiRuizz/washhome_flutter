import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../theme/app_colors.dart';

class WHAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WHAppBar({
    super.key,
    this.title,
    this.actions,
    this.showBack = true,
    this.centerTitle = false,
    this.onBack,
    this.bottom,
  });

  final String? title;
  final List<Widget>? actions;
  final bool showBack;
  final bool centerTitle;
  final VoidCallback? onBack;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  /// Back with nothing underneath (deep link, page opened with go) goes to the
  /// start instead of closing the app; the router sends Washers to /washer.
  static void back(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    if (router == null) {
      Navigator.of(context).maybePop();
    } else if (router.canPop()) {
      router.pop();
    } else {
      router.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final appBar = AppBar(
      title: title == null ? null : Text(title!),
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: showBack
          ? Semantics(
              button: true,
              label: 'Voltar',
              child: IconButton(
                icon: Icon(PhosphorIcons.arrowLeft),
                onPressed: onBack ?? () => back(context),
              ),
            )
          : null,
      actions: actions,
      bottom: bottom,
      surfaceTintColor: AppColors.transparent,
    );
    if (!showBack) return appBar;
    // The phone's back button follows the same rule as the arrow.
    return PopScope(
      canPop: GoRouter.maybeOf(context)?.canPop() ?? true,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) onBack != null ? onBack!() : back(context);
      },
      child: appBar,
    );
  }
}
