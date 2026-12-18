import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_shimmer.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../addresses_controller.dart';

class AddressesPage extends ConsumerWidget {
  const AddressesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addressesControllerProvider);
    return Scaffold(
      appBar: const WHAppBar(title: 'Endereços'),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/addresses/new'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        child: Icon(PhosphorIcons.plus),
      ),
      body: switch (state) {
        AsyncLoading() => const Padding(
            padding: EdgeInsets.all(20),
            child: Column(children: [WHShimmerCard(), SizedBox(height: 12), WHShimmerCard()]),
          ),
        AsyncError(:final error) => WHErrorState(
            message: error.toString(),
            onRetry: () => ref.invalidate(addressesControllerProvider),
          ),
        AsyncData(:final value) => value.isEmpty
            ? WHEmptyState(
                message: 'Cadastre um endereço para receber a lavagem.',
                icon: PhosphorIcons.mapPin,
                actionLabel: 'Adicionar endereço',
                onAction: () => context.push('/addresses/new'),
              )
            : ListView.separated(
                padding: EdgeInsets.fromLTRB(20, 20, 20, 100 + MediaQuery.paddingOf(context).bottom),
                itemCount: value.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final address = value[index];
                  return WHCard(
                    onTap: () => context.push('/addresses/new?edit=${address.id}'),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.10),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(PhosphorIcons.mapPin, color: AppColors.primary),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(address.label, style: Theme.of(context).textTheme.titleMedium),
                                  const SizedBox(width: 8),
                                  Text(
                                    '· ${address.kind.label}',
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(address.shortAddress, style: Theme.of(context).textTheme.bodySmall),
                              if (address.notes != null && address.notes!.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  address.notes!,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        fontStyle: FontStyle.italic,
                                      ),
                                ),
                              ],
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Icon(
                                    address.hasWaterAndPower
                                        ? PhosphorIcons.checkCircle
                                        : PhosphorIcons.warning,
                                    size: 15,
                                    color: address.hasWaterAndPower
                                        ? AppColors.success
                                        : AppColors.warning,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    address.hasWaterAndPower
                                        ? 'Água e energia disponíveis'
                                        : 'Sem água/energia informada',
                                    style: Theme.of(context).textTheme.labelSmall,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: Icon(PhosphorIcons.trash, color: AppColors.error),
                          tooltip: 'Excluir endereço',
                          onPressed: () async {
                            final confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: const Text('Excluir endereço?'),
                                    content: Text('Remover ${address.label}?'),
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
                                  .read(addressesControllerProvider.notifier)
                                  .remove(address.id);
                            }
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
      },
    );
  }
}
