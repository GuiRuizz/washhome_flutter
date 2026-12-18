import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_shimmer.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../vehicles_controller.dart';

class VehiclesPage extends ConsumerWidget {
  const VehiclesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesControllerProvider);
    return Scaffold(
      appBar: const WHAppBar(title: 'Meus veículos'),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/vehicles/new'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        child: Icon(PhosphorIcons.plus),
      ),
      body: switch (state) {
        AsyncLoading() => const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [WHShimmerCard(), SizedBox(height: 12), WHShimmerCard()],
            ),
          ),
        AsyncError(:final error) => WHErrorState(
            message: error.toString(),
            onRetry: () => ref.invalidate(vehiclesControllerProvider),
          ),
        AsyncData(:final value) => value.isEmpty
            ? WHEmptyState(
                message: 'Você ainda não cadastrou nenhum veículo.',
                icon: PhosphorIcons.car,
                actionLabel: 'Adicionar veículo',
                onAction: () => context.push('/vehicles/new'),
              )
            : RefreshIndicator(
                onRefresh: () async => ref.invalidate(vehiclesControllerProvider),
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(20, 20, 20, 100 + MediaQuery.paddingOf(context).bottom),
                  itemCount: value.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final vehicle = value[index];
                    return WHCard(
                      onTap: () => context.push('/vehicles/${vehicle.id}/edit'),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Icon(PhosphorIcons.car, color: AppColors.primary),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        vehicle.displayName,
                                        style: Theme.of(context).textTheme.titleMedium,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (vehicle.isPrimary) ...[
                                      const SizedBox(width: 8),
                                      const WHStatusBadge(
                                        label: 'Principal',
                                        color: AppColors.primary,
                                        compact: true,
                                      ),
                                    ],
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${vehicle.plate} · ${vehicle.color} · ${vehicle.type.label}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          PopupMenuButton<String>(
                            onSelected: (option) async {
                              if (option == 'edit') {
                                context.push('/vehicles/${vehicle.id}/edit');
                              } else if (option == 'delete') {
                                final confirm = await showDialog<bool>(
                                      context: context,
                                      builder: (dialogContext) => AlertDialog(
                                        title: const Text('Excluir veículo?'),
                                        content: Text('Remover ${vehicle.displayName} da sua lista?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(dialogContext, false),
                                            child: const Text('Cancelar'),
                                          ),
                                          TextButton(
                                            onPressed: () => Navigator.pop(dialogContext, true),
                                            child: const Text('Excluir'),
                                          ),
                                        ],
                                      ),
                                    ) ??
                                    false;
                                if (confirm && context.mounted) {
                                  await ref
                                      .read(vehiclesControllerProvider.notifier)
                                      .remove(vehicle.id);
                                }
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(value: 'edit', child: Text('Editar')),
                              const PopupMenuItem(value: 'delete', child: Text('Excluir')),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
      },
    );
  }
}
