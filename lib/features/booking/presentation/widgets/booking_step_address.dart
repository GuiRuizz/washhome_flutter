import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../addresses/presentation/addresses_controller.dart';
import '../booking_controller.dart';

class BookingStepAddress extends ConsumerWidget {
  const BookingStepAddress({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(addressesControllerProvider);
    final selected = ref.watch(bookingControllerProvider).addressId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Onde vamos lavar?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Escolha um endereço salvo ou cadastre um novo.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        switch (state) {
          AsyncData(:final value) => value.isEmpty
              ? const WHEmptyState(message: 'Nenhum endereço cadastrado')
              : Column(
                  children: [
                    for (final address in value)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: WHCard(
                          onTap: () => ref
                              .read(bookingControllerProvider.notifier)
                              .setAddress(address.id),
                          borderColor: selected == address.id ? AppColors.primary : null,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(
                                selected == address.id
                                    ? PhosphorIcons.checkCircle
                                    : PhosphorIcons.mapPin,
                                color: AppColors.primaryOn(context),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(address.label, style: Theme.of(context).textTheme.titleMedium),
                                    const SizedBox(height: 4),
                                    Text(address.shortAddress, style: Theme.of(context).textTheme.bodySmall),
                                    if (address.notes != null) ...[
                                      const SizedBox(height: 6),
                                      Text(address.notes!, style: Theme.of(context).textTheme.labelSmall),
                                    ],
                                    const SizedBox(height: 6),
                                    Text(
                                      address.hasWaterAndPower
                                          ? 'Com água e energia'
                                          : 'Sem água/energia informada',
                                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                            color: address.hasWaterAndPower
                                                ? AppColors.success
                                                : AppColors.warning,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
          AsyncError(:final error) => WHErrorState(message: error.toString()),
          AsyncLoading() => const WHLoadingState(),
        },
        TextButton.icon(
          onPressed: () => context.push('/addresses/new'),
          icon: Icon(PhosphorIcons.plus),
          label: const Text('Cadastrar endereço agora'),
        ),
      ],
    );
  }
}
