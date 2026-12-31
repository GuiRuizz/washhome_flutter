import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_section_header.dart';
import '../../../../core/widgets/wh_shimmer.dart';
import '../../../../core/widgets/wh_status_badge.dart';
import '../../../../core/widgets/wh_waterline.dart';
import '../../../addresses/presentation/addresses_controller.dart';
import '../../../auth/presentation/auth_controller.dart';
import '../../../orders/presentation/orders_stream.dart';
import '../../../services/presentation/catalog_controller.dart';
import '../../../services/presentation/widgets/service_card.dart';
import '../../../../core/features/feature_flags.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String? _selectedAddressId;

  void _selectAddress(List<Address> addresses) {
    if (addresses.isEmpty) {
      context.push('/addresses/new');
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
                  context.push('/addresses/new');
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
    final country = selectedAddress?.country ?? baseCountry;
    final catalog = ref.watch(catalogProvider(country));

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
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Vamos deixar seu carro brilhando?',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Tooltip(
                      message: 'Perfil',
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => context.go('/profile'),
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: AppColors.primary.withValues(alpha: 0.14),
                          // API paths ("media/avatars/...") resolve against the API; Google's are absolute.
                          backgroundImage: (user?.photoUrl?.isNotEmpty ?? false)
                              ? NetworkImage(ref.read(apiClientProvider).mediaUrl(user!.photoUrl!))
                              : null,
                          child: (user?.photoUrl?.isNotEmpty ?? false)
                              ? null
                              : Text(
                                  Formatters.initials(user?.name ?? 'Wash Home'),
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: AppColors.primaryOn(context),
                                      ),
                                ),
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
                      Icon(PhosphorIcons.mapPin, color: AppColors.primaryOn(context), size: 20),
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
            if (ref.watch(featureOnProvider(Feature.booking)))
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: _HeroCard(
                    onTap: () => context.push('/booking'),
                  ),
                ),
              ),
            if (country == baseCountry && ref.watch(featureOnProvider(Feature.detail)))
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  child: WHCard(
                    onTap: () => context.push('/booking?service=detail'),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.auto_awesome, color: AppColors.primary),
                      title: const Text('Detail com orçamento'),
                      subtitle: const Text('Uma loja especializada busca o carro, faz o detalhamento e devolve na sua casa.'),
                      trailing: const Icon(Icons.chevron_right),
                    ),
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
                          price: Formatters.minor(service.prices[VehicleType.hatch.value]!, value.currency),
                          onTap: () => context.push('/booking'),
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
                  mainAxisExtent: 72,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                delegate: SliverChildListDelegate([
                  _Shortcut(
                    icon: PhosphorIcons.car,
                    label: 'Meus veículos',
                    onTap: () => context.push('/vehicles'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.receipt,
                    label: 'Histórico',
                    onTap: () => context.go('/orders'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.mapPin,
                    label: 'Endereços',
                    onTap: () => context.push('/addresses'),
                  ),
                  _Shortcut(
                    icon: PhosphorIcons.sparkle,
                    label: 'Serviços',
                    onTap: () => context.push('/services'),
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

/// "Solicitar lavagem": ink card with the waterline rings and the yellow
/// signal CTA, as on the web.
class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final radius = BorderRadius.circular(AppTheme.radiusCard);
    return Semantics(
      button: true,
      label: 'Solicitar lavagem. Escolha o serviço e o horário. O Washer vai até você.',
      excludeSemantics: true,
      child: Material(
        color: AppColors.ink,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Stack(
            children: [
              const Positioned(right: -300, bottom: -330, child: WHWaterline()),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Solicitar lavagem',
                      style: theme.textTheme.headlineSmall?.copyWith(color: AppColors.white),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Escolha o serviço e o horário. O Washer vai até você.',
                      style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.white.withValues(alpha: 0.7)),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: AppColors.signal,
                        borderRadius: BorderRadius.circular(AppTheme.radiusControl),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Pedir agora',
                            style: theme.textTheme.labelLarge?.copyWith(color: AppColors.ink),
                          ),
                          const SizedBox(width: 8),
                          Icon(PhosphorIcons.arrowRight, size: 16, color: AppColors.ink),
                        ],
                      ),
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

class _ActiveOrderCard extends StatelessWidget {
  const _ActiveOrderCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final progress = order.progress;
    return WHCard(
      onTap: () => context.push('/tracking/${order.id}'),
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
                    child: Container(color: AppColors.primary),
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
                      color: AppColors.primaryOn(context),
                      fontSize: 14,
                    ),
              ),
              const SizedBox(width: 6),
              Icon(PhosphorIcons.arrowRight, size: 16, color: AppColors.primaryOn(context)),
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
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppTheme.radiusControl),
            ),
            child: Icon(icon, color: AppColors.primaryOn(context), size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: Theme.of(context).textTheme.titleSmall)),
        ],
      ),
    );
  }
}
