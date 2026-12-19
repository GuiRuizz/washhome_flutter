import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../domain/washer_models.dart';
import '../washer_providers.dart';

class GoalsPage extends ConsumerWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final goals = ref.watch(goalsProvider);
    return Scaffold(
      appBar: WHAppBar(title: 'Metas'),
      body: switch (goals) {
        AsyncData(:final value) when value.goals.isEmpty =>
          const WHEmptyState(message: 'Nenhuma meta no momento', icon: Icons.emoji_events_outlined),
        AsyncData(:final value) => RefreshIndicator(
            onRefresh: () async => ref.invalidate(goalsProvider),
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
              children: [
                Text('Cada nível alcançado cai como bônus na sua carteira.',
                    style: Theme.of(context).textTheme.bodySmall),
                for (final g in value.goals) ...[const SizedBox(height: 16), _GoalCard(goal: g)],
              ],
            ),
          ),
        AsyncError(:final error) => WHErrorState(message: '$error', onRetry: () => ref.invalidate(goalsProvider)),
        _ => const WHLoadingState(),
      },
    );
  }
}

class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.goal});

  final ProviderGoal goal;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String value(int n) => goalValue(goal.metric, n, Formatters.currency);
    final next = goal.levels.where((l) => !l.achieved).firstOrNull;
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(goal.title, style: theme.textTheme.titleMedium)),
              Text(goalPeriodLabel[goal.period] ?? '', style: theme.textTheme.labelSmall),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            next == null
                ? '${value(goal.progress)} · todos os níveis alcançados'
                : '${value(goal.progress)} de ${value(next.target)} para o nível ${next.level}',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: next == null ? 1 : (goal.progress / next.target).clamp(0, 1).toDouble(),
              minHeight: 6,
            ),
          ),
          if (goal.periodEndsAt != null) ...[
            const SizedBox(height: 6),
            Text('Renova em ${Formatters.date(goal.periodEndsAt!)}', style: theme.textTheme.bodySmall),
          ],
          const SizedBox(height: 12),
          for (final l in goal.levels)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: l.achieved ? AppColors.success : theme.colorScheme.surfaceContainerHighest,
                    foregroundColor: l.achieved ? AppColors.white : theme.colorScheme.onSurfaceVariant,
                    child: l.achieved
                        ? const Icon(Icons.check, size: 16)
                        : Text('${l.level}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text('Nível ${l.level} · ${value(l.target)}')),
                  Text('+${Formatters.currency(l.bonusCents / 100)}', style: theme.textTheme.titleSmall),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
