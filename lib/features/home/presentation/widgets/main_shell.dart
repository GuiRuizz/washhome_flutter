import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/user.dart';
import '../../../../core/features/feature_flags.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../../../tutorial/tutorial.dart';

/// One bottom tab: the shell branch it opens (see app_router).
typedef ShellTab = ({int branch, IconData icon, String label});

/// Bottom navigation, the same tabs the web shows on mobile for each role.
class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  // Branch indexes, in the order app_router declares them.
  static const _home = 0,
      _orders = 1,
      _profile = 2,
      _store = 3,
      _washer = 4,
      _wallet = 5,
      _tutorials = 6;

  static List<ShellTab> tabsFor({required bool washer, bool store = true}) => (washer
      ? [
          (branch: _washer, icon: PhosphorIcons.wrench, label: 'Serviços'),
          (branch: _wallet, icon: PhosphorIcons.wallet, label: 'Carteira'),
          (branch: _tutorials, icon: PhosphorIcons.graduationCap, label: 'Tutoriais'),
          (branch: _store, icon: PhosphorIcons.shoppingBag, label: 'Loja'),
          (branch: _profile, icon: PhosphorIcons.user, label: 'Perfil'),
        ]
      : [
          (branch: _home, icon: PhosphorIcons.house, label: 'Início'),
          (
            branch: _orders,
            icon: PhosphorIcons.clipboardText,
            label: 'Pedidos',
          ),
          (branch: _store, icon: PhosphorIcons.shoppingBag, label: 'Loja'),
          (branch: _profile, icon: PhosphorIcons.user, label: 'Perfil'),
        ])
      .where((t) => store || t.branch != _store)
      .toList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final washer = ref.watch(authControllerProvider).value?.isWasher ?? false;
    final tabs = tabsFor(washer: washer, store: ref.watch(featureOnProvider(Feature.store)));
    final current = tabs.indexWhere(
      (t) => t.branch == navigationShell.currentIndex,
    );
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final first = tabs.first.branch;
    // Back on another tab returns to the first one; on the first it leaves the app.
    return PopScope(
      canPop: navigationShell.currentIndex == first,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) navigationShell.goBranch(first);
      },
      child: Scaffold(
        body: TutorialGate(child: navigationShell),
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: isDark ? AppColors.borderDark : AppColors.borderLight,
              ),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: current < 0 ? 0 : current,
            onTap: (i) => navigationShell.goBranch(
              tabs[i].branch,
              initialLocation: tabs[i].branch == navigationShell.currentIndex,
            ),
            items: [
              for (final t in tabs)
                BottomNavigationBarItem(icon: Icon(t.icon), label: t.label),
            ],
          ),
        ),
      ),
    );
  }
}
