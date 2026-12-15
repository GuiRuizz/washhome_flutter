import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../../domain/entities/booking_state.dart';
import '../booking_controller.dart';

class BookingStepVehicle extends ConsumerWidget {
  const BookingStepVehicle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(vehiclesControllerProvider);
    final cars = ref.watch(bookingControllerProvider).cars;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Qual veículo será lavado?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Escolha até $maxOrderCars carros. Cada um pode ter um serviço diferente.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        switch (state) {
          AsyncData(:final value) => value.isEmpty
              ? const WHEmptyState(message: 'Cadastre um veículo para continuar')
              : Column(
                  children: [
                    for (final vehicle in value)
                      _VehicleOption(
                        vehicle: vehicle,
                        selected: cars.any((c) => c.vehicleId == vehicle.id),
                        full: cars.length >= maxOrderCars,
                      ),
                  ],
                ),
          AsyncError(:final error) => WHErrorState(message: error.toString()),
          AsyncLoading() => const WHLoadingState(),
        },
        TextButton.icon(
          onPressed: () => context.push('/vehicles/new'),
          icon: Icon(PhosphorIcons.plus),
          label: const Text('Cadastrar veículo agora'),
        ),
      ],
    );
  }
}

class _VehicleOption extends ConsumerWidget {
  const _VehicleOption({required this.vehicle, required this.selected, required this.full});

  final Vehicle vehicle;
  final bool selected;
  final bool full;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enabled = selected || !full;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: WHCard(
          onTap: enabled ? () => ref.read(bookingControllerProvider.notifier).toggleCar(vehicle.id) : null,
          borderColor: selected ? AppColors.primary : null,
          child: Row(
            children: [
              Icon(
                selected ? PhosphorIcons.checkSquare : PhosphorIcons.square,
                color: AppColors.primaryOn(context),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(vehicle.displayName, style: Theme.of(context).textTheme.titleMedium),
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
    );
  }
}
