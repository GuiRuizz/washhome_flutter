import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Bottom navigation shell for Início · Pedidos · Perfil.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  int get _index => navigationShell.currentIndex;

  void _onTap(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.house),
            label: l10n.home,
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.receipt),
            label: l10n.orders,
          ),
          BottomNavigationBarItem(
            icon: Icon(PhosphorIcons.user),
            label: l10n.profile,
          ),
        ],
      ),
      floatingActionButton: _index == 0
          ? Semantics(
              button: true,
              label: l10n.requestWash,
              child: FloatingActionButton(
                onPressed: () => context.go('/booking'),
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                child: Icon(PhosphorIcons.plus),
              ),
            )
          : null,
    );
  }
}
