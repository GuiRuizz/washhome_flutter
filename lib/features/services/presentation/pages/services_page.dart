import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/wash_service.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/features/feature_flags.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_section_header.dart';
import '../../../../core/widgets/wh_shimmer.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../detail/detail_repository.dart';
import '../../../detail/detail_widgets.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../catalog_controller.dart';
import '../widgets/service_card.dart';

class ServicesPage extends ConsumerWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catalog = ref.watch(catalogControllerProvider);
    final vehicles = ref.watch(vehiclesControllerProvider).value ?? const [];
    final primary = vehicles.isEmpty
        ? null
        : vehicles.firstWhere(
            (v) => v.isPrimary,
            orElse: () => vehicles.first,
          );
    final calculate = ref.read(calculatePriceProvider);

    return Scaffold(
      appBar: const WHAppBar(title: 'Serviços'),
      body: SafeArea(
        child: switch (catalog) {
          AsyncLoading() => const Padding(
              padding: EdgeInsets.all(20),
              child: Column(children: [WHShimmerCard(), SizedBox(height: 12), WHShimmerCard()]),
            ),
          AsyncError(:final error) => WHErrorState(
              message: error.toString(),
              onRetry: () => ref.invalidate(catalogControllerProvider),
            ),
          AsyncData(:final value) => ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  primary == null
                      ? 'Preços para hatch · cadastre um veículo para ver o valor exato'
                      : 'Preços para ${primary.displayName} (${primary.type.label})',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                const WHSectionHeader(title: 'Escolha seu serviço'),
                const SizedBox(height: 8),
                for (final service in value.services.where((s) => fitsVehicle(s.carOnly, primary?.type)))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WHServiceCard(
                      service: service,
                      price: calculate.call(
                        service: service,
                        vehicleType: primary?.type ?? VehicleType.hatch,
                        multipliers: value.multipliers,
                      ).total,
                      onTap: () => context.push('/booking'),
                    ),
                  ),
                if (ref.watch(featureOnProvider(Feature.detail))) ...[
                  const SizedBox(height: 20),
                  const WHSectionHeader(title: 'Detail com orçamento'),
                  const SizedBox(height: 8),
                  WHCard(
                    onTap: () => context.push('/booking?service=detail'),
                    child: Text(
                      'Uma loja especializada busca o carro, faz o detalhamento e devolve. '
                      'O preço vem no orçamento da loja, com os adicionais que você pedir.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  const SizedBox(height: 8),
                  switch (ref.watch(detailShopsProvider((null, null)))) {
                    AsyncData(:final value) when value.isNotEmpty => Column(
                        children: [
                          for (final shop in value)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: WHCard(child: ShopLine(shop: shop)),
                            ),
                        ],
                      ),
                    AsyncLoading() => const LinearProgressIndicator(),
                    _ => Text(
                        'Nenhuma loja atendendo agora. No pedido você vê as lojas livres no horário que escolher.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  },
                ],
                const SizedBox(height: 20),
                const WHSectionHeader(title: 'Adicionais'),
                const SizedBox(height: 8),
                for (final addOn in value.addOns)
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.add_circle_outline),
                      title: Text(addOn.name),
                      trailing: Text(
                        '+ ${Formatters.currency(addOn.price)}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primaryOn(context),
                            ),
                      ),
                    ),
                  ),
              ],
            ),
        },
      ),
    );
  }
}
