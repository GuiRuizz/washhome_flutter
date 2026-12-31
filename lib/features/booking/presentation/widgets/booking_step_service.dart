import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/wash_service.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/features/feature_flags.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../services/presentation/catalog_controller.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../booking_controller.dart';
import '../booking_quote.dart';

class BookingStepService extends ConsumerWidget {
  const BookingStepService({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(bookingCatalogProvider);
    final booking = ref.watch(bookingControllerProvider);
    final vehicles = ref.watch(vehiclesControllerProvider).value ?? <Vehicle>[];
    final brazil = (ref.watch(bookingAddressProvider)?.country ?? baseCountry) == baseCountry;
    final lines = bookingLines(booking, vehicles, catalog.value);
    if (lines.isEmpty) return const WHEmptyState(message: 'Escolha um veículo primeiro');
    final active = booking.activeCar.clamp(0, lines.length - 1);
    final line = lines[active];
    final vehicle = line.vehicle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Escolha o serviço', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          lines.length > 1
              ? 'Escolha o serviço de cada carro. Toque no carro para trocar.'
              : 'Escolha o serviço e, se quiser, adicionais.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        if (lines.length > 1) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = 0; i < lines.length; i++)
                WHChip(
                  label: '${lines[i].vehicle?.displayName ?? 'Carro'}'
                      '${booking.detail ? ' · Detail' : lines[i].priceCents == null ? '' : ' · ${Formatters.minor(lines[i].priceCents!, catalog.value!.currency)}'}',
                  selected: i == active,
                  onSelected: () => ref.read(bookingControllerProvider.notifier).setActiveCar(i),
                ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        switch (catalog) {
          AsyncData(:final value) => Column(
              children: [
                for (final service in value.services.where((s) => fitsVehicle(s.carOnly, vehicle?.type)))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WHCard(
                      onTap: () => ref
                          .read(bookingControllerProvider.notifier)
                          .selectService(service.id),
                      borderColor: !booking.detail && line.car.serviceId == service.id ? AppColors.primary : null,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            !booking.detail && line.car.serviceId == service.id
                                ? PhosphorIcons.checkCircle
                                : PhosphorIcons.sparkle,
                            color: AppColors.primaryOn(context),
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
                                  '${service.durationMin} min · ${Formatters.minor(service.prices[(vehicle?.type ?? VehicleType.hatch).value]!, value.currency)}',
                                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                        color: AppColors.primaryOn(context),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (brazil && ref.watch(featureOnProvider(Feature.detail)))
                  WHCard(
                    onTap: () => ref.read(bookingControllerProvider.notifier).selectDetail(),
                    borderColor: booking.detail ? AppColors.primary : null,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          booking.detail ? PhosphorIcons.checkCircle : Icons.auto_awesome,
                          color: AppColors.primaryOn(context),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Detail com orçamento', style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(
                                'Uma loja especializada busca o carro, faz o detalhamento e devolve. '
                                'Um orçamento só para todos os carros.',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                Text('Adicionais (opcional)', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                for (final addOn in value.addOns.where((a) => fitsVehicle(a.carOnly, vehicle?.type)))
                  CheckboxListTile(
                    value: line.car.addOnIds.contains(addOn.id),
                    onChanged: (_) => ref
                        .read(bookingControllerProvider.notifier)
                        .toggleAddOn(addOn.id),
                    title: Text(addOn.name),
                    secondary: Icon(PhosphorIcons.plus, color: AppColors.primary),
                    subtitle: Text(booking.detail ? 'No orçamento da loja' : '+ ${Formatters.minor(addOn.priceCents, value.currency)}'),
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                  ),
              ],
            ),
          AsyncError(:final error) => WHErrorState(
              message: error.toString(),
              onRetry: () => ref.invalidate(catalogProvider),
            ),
          AsyncLoading() => const WHLoadingState(),
        },
      ],
    );
  }
}
