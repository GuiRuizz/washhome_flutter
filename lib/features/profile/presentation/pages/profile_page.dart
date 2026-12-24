import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../../../tutorial/tutorial.dart';
import '../notifications_controller.dart';
import '../theme_controller.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sair da conta?'),
        content: const Text('Você precisará entrar novamente para continuar.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Sair'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref.read(authControllerProvider.notifier).logout();
    }
  }

  ImageProvider? _avatar(String? photo) {
    if (photo == null || photo.isEmpty) return null;
    // API paths ("media/avatars/...") resolve against the API; Google's are absolute.
    return NetworkImage(ref.read(apiClientProvider).mediaUrl(photo));
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final themeAsync = ref.watch(themeControllerProvider);
    final notificationsAsync = ref.watch(notificationsControllerProvider);
    final themePreference = themeAsync.value ?? ThemePreference.system;
    final notificationsEnabled = notificationsAsync.value ?? true;
    final avatar = _avatar(user?.photoUrl);

    return Scaffold(
      appBar: WHAppBar(title: 'Perfil', showBack: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 20, 20, 100 + MediaQuery.paddingOf(context).bottom),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            WHCard(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.15),
                    backgroundImage: avatar,
                    child: avatar == null
                        ? Text(
                            Formatters.initials(user?.name ?? 'Cliente'),
                            style: const TextStyle(
                              color: AppColors.primaryDark,
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user?.name ?? 'Cliente',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(user?.email ?? '', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 16),
                  OutlinedButton.icon(
                    onPressed: () => context.push('/profile/edit'),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Editar perfil'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle(context, 'Minha conta'),
            const SizedBox(height: 10),
            WHCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _tile(
                    icon: PhosphorIcons.car,
                    title: 'Meus veículos',
                    onTap: () => context.push('/vehicles'),
                  ),
                  _divider(context),
                  _tile(
                    icon: PhosphorIcons.mapPin,
                    title: 'Endereços',
                    onTap: () => context.push('/addresses'),
                  ),
                  _divider(context),
                  _tile(
                    icon: PhosphorIcons.creditCard,
                    title: 'Formas de pagamento',
                    subtitle: 'Pix, cartão ou dinheiro',
                    onTap: () => context.push('/info/payments'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle(context, 'Preferências'),
            const SizedBox(height: 10),
            WHCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Aparência', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: SegmentedButton<ThemePreference>(
                        segments: [
                          for (final preference in ThemePreference.values)
                            ButtonSegment<ThemePreference>(
                              value: preference,
                              label: Text(preference.label),
                            ),
                        ],
                        selected: {themePreference},
                        onSelectionChanged: (selection) {
                          if (selection.isEmpty) return;
                          ref
                              .read(themeControllerProvider.notifier)
                              .setPreference(selection.first);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Notificações'),
                    subtitle: const Text('Novidades e atualizações do pedido'),
                    value: notificationsEnabled,
                    onChanged: (value) => ref
                        .read(notificationsControllerProvider.notifier)
                        .setEnabled(value),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _sectionTitle(context, 'Suporte'),
            const SizedBox(height: 10),
            WHCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  if (user != null && user.role == 'customer') ...[
                    _tile(
                      icon: PhosphorIcons.graduationCap,
                      title: 'Ver tutorial',
                      onTap: () async {
                        final list = await ref.read(tutorialsProvider(user.role).future);
                        if (context.mounted) await showTutorials(context, visibleTutorials(ref, list));
                      },
                    ),
                    _divider(context),
                  ],
                  _tile(
                    icon: PhosphorIcons.question,
                    title: 'Ajuda e suporte',
                    onTap: () => context.push('/info/help'),
                  ),
                  _divider(context),
                  _tile(
                    icon: PhosphorIcons.fileText,
                    title: 'Termos de uso',
                    onTap: () => context.push('/info/terms'),
                  ),
                  _divider(context),
                  _tile(
                    icon: PhosphorIcons.shieldCheck,
                    title: 'Política de privacidade',
                    onTap: () => context.push('/info/privacy'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: _logout,
              icon: const Icon(Icons.logout, size: 18, color: AppColors.error),
              label: const Text('Sair da conta'),
              style: OutlinedButton.styleFrom(foregroundColor: AppColors.error),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(title, style: Theme.of(context).textTheme.titleMedium);
  }

  Widget _divider(BuildContext context) => Divider(
        height: 1,
        indent: 16,
        endIndent: 16,
        color: Theme.of(context).dividerColor,
      );

  Widget _tile({
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: onTap,
    );
  }
}
