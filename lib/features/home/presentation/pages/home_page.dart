import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_section_header.dart';
import '../../../../core/widgets/wh_shimmer.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../addresses/presentation/addresses_controller.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../../../orders/presentation/orders_stream.dart';
import '../../../services/presentation/catalog_controller.dart';
import '../../../services/presentation/widgets/service_card.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String? _selectedAddressId;

  void _selectAddress(List<Address> addresses) {
    if (addresses.isEmpty) {
      context.go('/addresses/new');
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Escolher endereço', style: Theme.of(sheetContext).textTheme.titleMedium),
              const SizedBox(height: 12),
              for (final address in addresses)
                ListTile(
                  leading: Icon(PhosphorIcons.mapPin, color: AppColors.primary),
                  title: Text(address.label),
                  subtitle: Text(address.shortAddress),
                  selected: address.id == _selectedAddressId,
                  onTap: () {
                    setState(() => _selectedAddressId = address.id);
                    Navigator.pop(sheetContext);
                  },
                ),
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  context.go('/addresses/new');
                },
                icon: Icon(PhosphorIcons.plus),
                label: const Text('Adicionar endereço'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authControllerProvider).value;
    final addresses = ref.watch(addressesControllerProvider);
    final orders = ref.watch(ordersStreamProvider);
    final catalog = ref.watch(catalogControllerProvider);
    final calculate = ref.read(calculatePriceProvider);

    final addressList = addresses.value ?? const <Address>[];
    if (_selectedAddressId == null && addressList.isNotEmpty) {
      _selectedAddressId = addressList.first.id;
    }
    final selectedAddress = addressList.isEmpty
        ? null
        : addressList.firstWhere(
            (a) => a.id == _selectedAddressId,
            orElse: () => addressList.first,
          );

    final activeOrders = orders.value?.where((o) => o.status.isActive).toList() ?? [];
    Order? activeOrder;
    if (activeOrders.isNotEmpty) {
      activeOrder = activeOrders.first;
    }

    final firstName = user?.name.split(' ').first ?? 'cliente';

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Olá, $firstName',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Vamos deixar seu carro brilhando?',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                      child: Text(
                        Formatters.initials(user?.name ?? 'Wash Home'),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.primary,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: WHCard(
                  onTap: () => _selectAddress(addressList),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      Icon(PhosphorIcons.mapPin, color: AppColors.primary, size: 20),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              selectedAddress?.label ?? 'Selecione um endereço',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              selectedAddress?.shortAddress ??
                                  'Toque para cadastrar onde quer a lavagem',
                              style: Theme.of(context).textTheme.bodySmall,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      Icon(PhosphorIcons.caretDown, size: 18),
                    ],
                  ),
                ),
              ),
            ),
            if (activeOrder != null)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                  child: _ActiveOrderCard(order: activeOrder),
                ),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: _HeroCard(
                  onTap: () => context.go('/booking'),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: WHSectionHeader(title: 'Serviços populares'),
              ),
            ),
            SliverToBoxAdapter(
              child: switch (catalog) {
                AsyncData(:final value) => SizedBox(
                    height: 212,
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                      scrollDirection: Axis.horizontal,
                      itemCount: value.services.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final service = value.services[index];
                        return WHServiceCard(
                          service: service,
                          compact: true,
                          price: calculate.call(service: service, vehicleType: VehicleType.hatch)
                              .total,
                          onTap: () => context.go('/booking'),
                        );
                      },
                    ),
                  ),
                AsyncLoading() => const Padding(
                    padding: EdgeInsets.all(20),
                    child: WHShimmerCard(height: 190),
                  ),
                AsyncError(:final error) => Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(error.toString()),
                  ),
              },
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 8),
                child: WHSectionHeader(title: 'Atalhos'),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 92,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                delegate: SliverChildListDelegate([
                  _Shortcut(
                    icon: PhosphorIcons.car,
                    label: 'Meus veículos',
                    onTap: () => context.go('/vehicles'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.receipt,
                    label: 'Histórico',
                    onTap: () => context.go('/orders'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.mapPin,
                    label: 'Endereços',
                    onTap: () => context.go('/addresses'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.sparkle,
                    label: 'Serviços',
                    onTap: () => context.go('/services'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.storefront,
                    label: 'Loja',
                    onTap: () => context.push('/store'),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: AppGradients.metal,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(PhosphorIcons.sparkle, color: AppColors.white, size: 28),
              const SizedBox(height: 18),
              Text(
                'Solicitar lavagem',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.white,
                      fontSize: 24,
                    ),
              ),
              const SizedBox(height: 6),
              Text(
                'Seu carro limpo, sem sair do lugar.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.white.withValues(alpha: 0.85),
                    ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Pedir agora',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppColors.primaryDark,
                          ),
                    ),
                    const SizedBox(width: 8),
                    Icon(PhosphorIcons.arrowRight, size: 18, color: AppColors.primaryDark),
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

class _ActiveOrderCard extends StatelessWidget {
  const _ActiveOrderCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final progress = (order.status.progressIndex + 1) / 6;
    return WHCard(
      onTap: () => context.go('/tracking/${order.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              WHStatusBadge(
                label: order.status.label,
                color: order.status.color,
                icon: PhosphorIcons.circleNotch,
              ),
              const Spacer(),
              Text(order.id, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            order.title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            order.isOnDemand ? 'Lavagem imediata' : Formatters.dateTime(order.scheduledAt),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 6,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.borderDark
                          : AppColors.borderLight,
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(decoration: BoxDecoration(gradient: AppGradients.metal)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                'Acompanhar pedido',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.primary,
                    ),
              ),
              const SizedBox(width: 6),
              Icon(PhosphorIcons.arrowRight, size: 16, color: AppColors.primary),
            ],
          ),
        ],
      ),
    );
  }
}

class _Shortcut extends StatelessWidget {
  const _Shortcut({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return WHCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          Text(label, style: Theme.of(context).textTheme.labelMedium),
        ],
      ),
    );
  }
}
