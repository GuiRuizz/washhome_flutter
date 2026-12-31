import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/domain/entities/order.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers.dart';
import '../../../../core/features/feature_flags.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_section_header.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../../../orders/presentation/widgets/response_deadline.dart';
import '../../domain/washer_models.dart';
import '../washer_providers.dart';

class WasherHomePage extends ConsumerStatefulWidget {
  const WasherHomePage({super.key});

  @override
  ConsumerState<WasherHomePage> createState() => _WasherHomePageState();
}

class _WasherHomePageState extends ConsumerState<WasherHomePage> {
  String? _accepting;

  void _toast(String message) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

  Future<void> _setAvailable(bool value) async {
    try {
      await ref.read(washerRepositoryProvider).setAvailability(value);
      refreshWasher(ref);
    } on AppException catch (e) {
      _toast(e.message);
    }
  }

  Future<void> _accept(Order order) async {
    setState(() => _accepting = order.id);
    try {
      await ref.read(washerRepositoryProvider).accept(order.id);
      _toast('Serviço aceito!');
      refreshWasher(ref);
    } on AppException catch (e) {
      _toast(e.message);
      ref.invalidate(availableJobsProvider);
    } finally {
      if (mounted) setState(() => _accepting = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(washerProfileProvider);
    final name = ref.watch(authControllerProvider).value?.name.split(' ').first ?? '';
    // Without a Pix key the API refuses jobs in Brazil: send them to add one first.
    ref.listen(washerProfileProvider, (_, next) {
      if (next.value?.canWork == false) context.go('/washer/wallet');
    });
    final canWork = profile.value?.canWork == true;
    final available = profile.value?.isAvailable ?? false;

    return Scaffold(
      appBar: WHAppBar(
        title: 'Olá, $name',
        showBack: false,
      ),
      body: RefreshIndicator(
        onRefresh: () async => refreshWasher(ref),
        child: ListView(
          padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
          children: [
            if (profile case AsyncData(:final value))
              WHCard(
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: value.isAvailable,
                  onChanged: _setAvailable,
                  title: Text(value.isAvailable ? 'Disponível' : 'Indisponível'),
                  subtitle: Text('★ ${value.rating.toStringAsFixed(1)} · ${value.ratingCount} avaliações'),
                ),
              )
            else if (profile case AsyncError(:final error))
              WHErrorState(message: '$error', onRetry: () => ref.invalidate(washerProfileProvider)),
            const SizedBox(height: 16),
            _Stats(country: canWork ? profile.value!.country : null),
            if (ref.watch(featureOnProvider(Feature.detail))) ...[
              const SizedBox(height: 12),
              WHCard(
                onTap: () => context.push('/washer/shop'),
                child: const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(Icons.storefront_outlined, color: AppColors.primary),
                  title: Text('Minha loja de detail'),
                  subtitle: Text('Receba pedidos de detail com orçamento'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ),
            ],
            const SizedBox(height: 24),
            const WHSectionHeader(title: 'Em andamento'),
            const SizedBox(height: 12),
            switch (ref.watch(washerJobsProvider)) {
              AsyncData(:final value) when value.any((o) => o.status.isActive) => Column(
                  children: [
                    for (final order in value.where((o) => o.status.isActive))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: WHCard(
                          borderColor: AppColors.primary,
                          onTap: () => context.push('/washer/jobs/${order.id}'),
                          child: _JobSummary(order: order),
                        ),
                      ),
                  ],
                ),
              AsyncData() => const WHEmptyState(message: 'Nenhum serviço em andamento. Aceite um serviço disponível abaixo.'),
              AsyncError(:final error) =>
                WHErrorState(message: '$error', onRetry: () => ref.invalidate(washerJobsProvider)),
              _ => const WHLoadingState(),
            },
            const SizedBox(height: 24),
            const WHSectionHeader(title: 'Serviços disponíveis'),
            const SizedBox(height: 12),
            if (profile.hasValue && !available)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'Você está indisponível. Ative a disponibilidade para aceitar serviços.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.warning),
                ),
              ),
            if (canWork)
              switch (ref.watch(availableJobsProvider)) {
                AsyncData(:final value) when value.isNotEmpty => Column(
                    children: [
                      for (final order in value)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: WHCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _JobSummary(order: order),
                                const SizedBox(height: 12),
                                WHButton(
                                  label: 'Aceitar · ${Formatters.currency(order.earnings, order.currency)}',
                                  height: 48,
                                  loading: _accepting == order.id,
                                  onPressed: available && _accepting == null ? () => _accept(order) : null,
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                AsyncData() => const WHEmptyState(
                    message: 'Nenhum serviço disponível agora. Novos pedidos aparecem aqui automaticamente.',
                  ),
                AsyncError(:final error) =>
                  WHErrorState(message: '$error', onRetry: () => ref.invalidate(availableJobsProvider)),
                _ => const WHLoadingState(),
              },
            if (ref.watch(washerJobsProvider).value?.where((o) => !o.status.isActive).take(5).toList()
                case final history? when history.isNotEmpty) ...[
              const SizedBox(height: 24),
              const WHSectionHeader(title: 'Últimos serviços'),
              const SizedBox(height: 12),
              for (final order in history)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  onTap: () => context.push('/washer/jobs/${order.id}'),
                  title: Text(order.title),
                  subtitle: Text(Formatters.dateTime(order.scheduledAt)),
                  trailing: Text(Formatters.currency(order.earnings, order.currency)),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Stats extends ConsumerWidget {
  const _Stats({required this.country});

  /// Where they work; null while they can't.
  final String? country;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final earnings = ref.watch(earningsProvider);
    final wallet = country != null ? ref.watch(walletProvider).value : null;
    return switch (earnings) {
      // Rows instead of a fixed-ratio grid: cards grow with the text (font size, long labels).
      AsyncData(:final value) => Column(
          children: [
            _row(
              _Stat(
                label: country == null || country == baseCountry ? 'Ganho total' : 'Ganho total em reais',
                value: Formatters.currency(value.totalEarned),
              ),
              _Stat(
                label: 'Na carteira · ver',
                value: wallet == null
                    ? '—'
                    : [
                        if (country == baseCountry || wallet.balanceCents != 0 || wallet.otherBalances.isEmpty)
                          Formatters.minor(wallet.balanceCents),
                        for (final b in wallet.otherBalances) Formatters.minor(b.balanceCents, b.currency),
                      ].join(' · '),
                onTap: () => context.go('/washer/wallet'),
              ),
            ),
            const SizedBox(height: 12),
            _row(
              _Stat(label: 'Serviços concluídos', value: '${value.completedOrders}'),
              switch (closestGoal(ref.watch(goalsProvider).value?.goals ?? const [])) {
                final c? => _Stat(
                    label: '${c.goal.title} · ver',
                    value: goalFraction(c.goal.metric, c.goal.progress, c.next.target),
                    onTap: () => context.push('/washer/goals'),
                  ),
                null => _Stat(label: 'Metas · ver', value: '—', onTap: () => context.push('/washer/goals')),
              },
            ),
          ],
        ),
      AsyncError(:final error) => Text('$error', style: const TextStyle(color: AppColors.error)),
      _ => const WHLoadingState(),
    };
  }

  Widget _row(Widget a, Widget b) => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [Expanded(child: a), const SizedBox(width: 12), Expanded(child: b)],
        ),
      );
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.onTap});

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return WHCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 6),
          Text(value, style: Theme.of(context).textTheme.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}

class _JobSummary extends StatelessWidget {
  const _JobSummary({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(order.title, style: theme.textTheme.titleMedium)),
            WHStatusBadge(label: order.status.label, color: order.status.color, compact: true),
          ],
        ),
        const SizedBox(height: 8),
        for (final item in order.items)
          Text('${item.vehicle.displayName} · ${item.serviceLabel}', style: theme.textTheme.bodySmall),
        const SizedBox(height: 4),
        Text(
          order.isOnDemand ? 'Agora' : Formatters.dateTime(order.scheduledAt),
          style: theme.textTheme.bodySmall,
        ),
        Text('${order.address.district}, ${order.address.city}', style: theme.textTheme.bodySmall),
        ResponseDeadline(order: order, washer: true),
      ],
    );
  }
}
