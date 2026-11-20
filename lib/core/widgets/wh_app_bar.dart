import 'package:flutter/material.dart';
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
  Size get preferredSize => Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: title == null ? null : Text(title!),
      centerTitle: centerTitle,
      automaticallyImplyLeading: false,
      leading: showBack
          ? Semantics(
              button: true,
              label: 'Voltar',
              child: IconButton(
                icon: Icon(PhosphorIcons.caretLeft),
                onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              ),
            )
          : null,
      actions: actions,
      bottom: bottom,
      surfaceTintColor: AppColors.transparent,
    );
  }
}
