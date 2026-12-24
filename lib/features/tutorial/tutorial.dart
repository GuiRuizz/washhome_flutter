import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../core/features/feature_flags.dart';
import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/wh_card.dart';
import '../auth/presentation/auth_controller.dart';

/// How-to card served by GET /tutorials for the user's role (same text as the web).
class Tutorial {
  Tutorial(Map<String, dynamic> json)
      : id = json['id'] as String,
        title = json['title'] as String,
        steps = [for (final s in json['steps'] as List) s as String],
        feature = json['feature'] as String?;

  final String id;
  final String title;
  final List<String> steps;

  /// Feature flag it depends on; hidden when off.
  final String? feature;
}

/// Keyed by role: a customer who becomes a Washer gets the Washer list.
final tutorialsProvider = FutureProvider.family<List<Tutorial>, String>((ref, role) async {
  final data = await ref.read(apiClientProvider).get('/tutorials') as List;
  return [for (final t in data) Tutorial(t as Map<String, dynamic>)];
});

/// The tutorials of the role, without those of features that are off.
List<Tutorial> visibleTutorials(WidgetRef ref, List<Tutorial> all) => [
      for (final t in all)
        if (t.feature == null ||
            ref.watch(featureOnProvider(
              Feature.values.firstWhere((f) => f.key == t.feature, orElse: () => Feature.booking),
            )))
          t,
    ];

class _Steps extends StatelessWidget {
  const _Steps(this.tutorial);

  final Tutorial tutorial;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < tutorial.steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 11,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.12),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(tutorial.steps[i])),
                ],
              ),
            ),
        ],
      );
}

/// One tutorial per page; completes when closed (Pular, Concluir or outside tap).
Future<void> showTutorials(BuildContext context, List<Tutorial> list) {
  if (list.isEmpty) return Future.value();
  var page = 0;
  return showDialog<void>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) {
        final last = page == list.length - 1;
        return AlertDialog(
          title: Text(list[page].title),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Dica ${page + 1} de ${list.length}', style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 14),
                _Steps(list[page]),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: page == 0 ? () => Navigator.pop(context) : () => setState(() => page--),
              child: Text(page == 0 ? 'Pular' : 'Voltar'),
            ),
            FilledButton(
              onPressed: last ? () => Navigator.pop(context) : () => setState(() => page++),
              child: Text(last ? 'Concluir' : 'Próxima'),
            ),
          ],
        );
      },
    ),
  );
}

/// Shows the tips once after login, until closed (saved on the account).
class TutorialGate extends ConsumerStatefulWidget {
  const TutorialGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<TutorialGate> createState() => _TutorialGateState();
}

class _TutorialGateState extends ConsumerState<TutorialGate> {
  bool _shown = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final wanted = user != null && !user.tutorialDone && (user.role == 'customer' || user.role == 'provider');
    final list = wanted ? ref.watch(tutorialsProvider(user.role)).value : null;
    if (list != null && !_shown) {
      _shown = true;
      final visible = visibleTutorials(ref, list);
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;
        await showTutorials(context, visible);
        await ref.read(authControllerProvider.notifier).markTutorialDone();
      });
    }
    return widget.child;
  }
}

/// Washer tab: every tutorial, open, plus a button to replay the tips.
class TutorialsPage extends ConsumerWidget {
  const TutorialsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(authControllerProvider).value?.role ?? 'provider';
    final tutorials = ref.watch(tutorialsProvider(role));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tutoriais'),
        actions: [
          if (tutorials.value case final list?)
            TextButton.icon(
              onPressed: () => showTutorials(context, visibleTutorials(ref, list)),
              icon: const Icon(PhosphorIcons.playCircle),
              label: const Text('Ver as dicas'),
            ),
        ],
      ),
      body: switch (tutorials) {
        AsyncData(:final value) => ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final t in visibleTutorials(ref, value))
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: WHCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(PhosphorIcons.graduationCap, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Expanded(child: Text(t.title, style: Theme.of(context).textTheme.titleMedium)),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _Steps(t),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        AsyncError() => Center(
            child: TextButton(
              onPressed: () => ref.invalidate(tutorialsProvider(role)),
              child: const Text('Não foi possível carregar. Tentar de novo'),
            ),
          ),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}
