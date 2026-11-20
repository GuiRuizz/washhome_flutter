import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../booking_controller.dart';

class BookingStepVehicle extends ConsumerWidget {
  const BookingStepVehicle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesControllerProvider);
    final selected = ref.watch(bookingControllerProvider).vehicleId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Qual veículo será lavado?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'O tipo do veículo define o valor do serviço.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        switch (state) {
          AsyncData(:final value) => value.isEmpty
              ? const WHEmptyState(message: 'Cadastre um veículo para continuar')
              : Column(
                  children: [
                    for (final vehicle in value)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: WHCard(
                          onTap: () => ref
                              .read(bookingControllerProvider.notifier)
                              .setVehicle(vehicle.id),
                          borderColor: selected == vehicle.id ? AppColors.primary : null,
                          child: Row(
                            children: [
                              Icon(
                                selected == vehicle.id
                                    ? PhosphorIcons.checkCircle
                                    : PhosphorIcons.circle,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      vehicle.displayName,
                                      style: Theme.of(context).textTheme.titleMedium,
                                    ),
                                    Text(
                                      '${vehicle.plate} · ${vehicle.type.label} · ${vehicle.color}',
                                      style: Theme.of(context).textTheme.bodySmall,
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
          onPressed: () => context.go('/vehicles/new'),
          icon: Icon(PhosphorIcons.plus),
          label: const Text('Cadastrar veículo agora'),
        ),
      ],
    );
  }
}
