import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../services/presentation/catalog_controller.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../booking_controller.dart';

class BookingStepService extends ConsumerWidget {
  const BookingStepService({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogControllerProvider);
    final booking = ref.watch(bookingControllerProvider);
    final vehicles = ref.watch(vehiclesControllerProvider).value ?? <Vehicle>[];
    final vehicle = vehicles.isEmpty
        ? null
        : vehicles.firstWhere(
            (v) => v.id == booking.vehicleId,
            orElse: () => vehicles.first,
          );
    final calculate = ref.read(calculatePriceProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Escolha o serviço', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Você pode adicionar serviços extras na próxima etapa do resumo.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        switch (catalog) {
          AsyncData(:final value) => Column(
              children: [
                for (final service in value.services)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WHCard(
                      onTap: () => ref
                          .read(bookingControllerProvider.notifier)
                          .selectService(service.id),
                      borderColor: booking.serviceId == service.id ? AppColors.primary : null,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            booking.serviceId == service.id
                                ? PhosphorIcons.checkCircle
                                : PhosphorIcons.sparkle,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(service.name, style: Theme.of(context).textTheme.titleMedium),
                                const SizedBox(height: 4),
                                Text(service.description, style: Theme.of(context).textTheme.bodySmall),
                                const SizedBox(height: 8),
                                Text(
                                  '${service.durationMin} min · ${Formatters.currency(calculate.call(service: service, vehicleType: vehicle?.type ?? VehicleType.hatch, multipliers: value.multipliers).total)}',
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: AppColors.primary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                Text('Adicionais (opcional)', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final addOn in value.addOns)
                  CheckboxListTile(
                    value: booking.addOnIds.contains(addOn.id),
                    onChanged: (_) => ref
                        .read(bookingControllerProvider.notifier)
                        .toggleAddOn(addOn.id),
                    title: Text(addOn.name),
                    secondary: Icon(PhosphorIcons.plus, color: AppColors.primary),
                    subtitle: Text('+ ${Formatters.currency(addOn.price)}'),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  ),
              ],
            ),
          AsyncError(:final error) => WHErrorState(message: error.toString()),
          AsyncLoading() => const WHLoadingState(),
        },
      ],
    );
  }
}
