import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_logo.dart';
import '../../../../core/widgets/wh_waterline.dart';
import 'onboarding_controller.dart';

/// First launch: the web's auth panel (ink, headline, three highlights) on
/// one screen instead of a carousel.
class OnboardingPage extends ConsumerWidget {
  const OnboardingPage({super.key});

  static final _highlights = [
    (
      icon: PhosphorIcons.sparkle,
      title: 'Lavagem onde você estiver',
      text: 'Escolha o serviço e o Washer vai até sua casa ou trabalho.',
    ),
    (
      icon: PhosphorIcons.calendarCheck,
      title: 'Agende em poucos passos',
      text: 'Veículo, serviço, endereço, horário e pronto.',
    ),
    (
      icon: PhosphorIcons.mapTrifold,
      title: 'Acompanhe em tempo real',
      text: 'Veja o status do pedido e a posição do Washer no mapa.',
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    Future<void> finish() async {
      await ref.read(onboardingControllerProvider.notifier).complete();
      if (context.mounted) context.go('/auth/login');
    }

    return Scaffold(
      backgroundColor: AppColors.ink,
      body: Stack(
        children: [
          const Positioned(right: -330, bottom: -380, child: WHWaterline(size: 700)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const WHLogo(onDark: true),
                  const Spacer(),
                  Text(
                    'Seu carro limpo, sem sair do lugar.',
                    style: theme.textTheme.displayLarge?.copyWith(color: AppColors.white, fontSize: 36),
                  ),
                  const SizedBox(height: 36),
                  for (final h in _highlights)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(AppTheme.radiusControl),
                              border: Border.all(color: AppColors.white.withValues(alpha: 0.1)),
                            ),
                            child: Icon(h.icon, size: 20, color: AppColors.signal),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(h.title, style: theme.textTheme.titleSmall?.copyWith(color: AppColors.white)),
                                const SizedBox(height: 2),
                                Text(
                                  h.text,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: AppColors.white.withValues(alpha: 0.65),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  const Spacer(),
                  WHButton(
                    label: 'Começar',
                    icon: Icon(PhosphorIcons.arrowRight, size: 18, color: AppColors.white),
                    onPressed: finish,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
