import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../l10n/app_localizations.dart';
import 'onboarding_controller.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _pageController = PageController();
  int _current = 0;

  static final List<({IconData icon, String titleKey, String bodyKey})> _pages = [
    (icon: PhosphorIcons.car, titleKey: 'onboarding1Title', bodyKey: 'onboarding1Body'),
    (
      icon: PhosphorIcons.calendarBlank,
      titleKey: 'onboarding2Title',
      bodyKey: 'onboarding2Body'
    ),
    (icon: PhosphorIcons.mapPin, titleKey: 'onboarding3Title', bodyKey: 'onboarding3Body'),
  ];

  Future<void> _finish() async {
    await ref.read(onboardingControllerProvider.notifier).complete();
    if (mounted) context.go('/auth/login');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: _finish,
                child: Text(l10n.skip),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _current = index),
                itemBuilder: (context, index) {
                  final item = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 124,
                          height: 124,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.10),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primary.withValues(alpha: 0.25),
                            ),
                          ),
                          child: Icon(item.icon, size: 56, color: AppColors.primary),
                        ),
                        const SizedBox(height: 40),
                        Text(
                          _title(l10n, item.titleKey),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge?.copyWith(fontSize: 26),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _title(l10n, item.bodyKey),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_pages.length, (index) {
                final active = index == _current;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: active ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: active ? AppColors.primary : AppColors.borderLight,
                    borderRadius: BorderRadius.circular(999),
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              child: WHButton(
                label: _current == _pages.length - 1 ? l10n.getStarted : l10n.next,
                icon: Icon(
                  PhosphorIcons.arrowRight,
                  size: 18,
                  color: AppColors.white,
                ),
                onPressed: () {
                  if (_current == _pages.length - 1) {
                    _finish();
                  } else {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutCubic,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The generated localizations class exposes getters, looked up dynamically here.
  String _title(AppLocalizations l10n, String key) {
    return switch (key) {
      'onboarding1Title' => l10n.onboarding1Title,
      'onboarding1Body' => l10n.onboarding1Body,
      'onboarding2Title' => l10n.onboarding2Title,
      'onboarding2Body' => l10n.onboarding2Body,
      'onboarding3Title' => l10n.onboarding3Title,
      _ => l10n.onboarding3Body,
    };
  }
}
