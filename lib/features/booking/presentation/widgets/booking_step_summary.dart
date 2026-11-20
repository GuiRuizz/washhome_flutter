import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/domain/entities/wash_service.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../addresses/presentation/addresses_controller.dart';
import '../../../services/presentation/catalog_controller.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../booking_controller.dart';

class BookingStepSummary extends ConsumerStatefulWidget {
  const BookingStepSummary({super.key});

  @override
  ConsumerState<BookingStepSummary> createState() => _BookingStepSummaryState();
}

class _BookingStepSummaryState extends ConsumerState<BookingStepSummary> {
  final _couponController = TextEditingController();
  String? _couponMessage;
  bool _checkingCoupon = false;

  @override
  void initState() {
    super.initState();
    final code = ref.read(bookingControllerProvider).couponCode;
    if (code != null) _couponController.text = code;
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  Future<void> _applyCoupon() async {
    setState(() {
      _checkingCoupon = true;
      _couponMessage = null;
    });
    ref.read(bookingControllerProvider.notifier).setCouponCode(_couponController.text);
    final error = await ref.read(bookingControllerProvider.notifier).applyCoupon();
    if (!mounted) return;
    setState(() {
      _checkingCoupon = false;
      _couponMessage = error ?? 'Cupom aplicado com sucesso!';
    });
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookingControllerProvider);
    final catalog = ref.watch(catalogControllerProvider).value;
    final vehicles = ref.watch(vehiclesControllerProvider).value ?? <Vehicle>[];
    final addresses = ref.watch(addressesControllerProvider).value ?? const [];
    final services = catalog?.services ?? const <WashService>[];

    final vehicle = vehicles.isEmpty
        ? null
        : vehicles.firstWhere(
            (v) => v.id == booking.vehicleId,
            orElse: () => vehicles.first,
          );
    final address = addresses.isEmpty
        ? null
        : addresses.firstWhere(
            (a) => a.id == booking.addressId,
            orElse: () => addresses.first,
          );
    final service = services.isEmpty
        ? null
        : services.firstWhere(
            (s) => s.id == booking.serviceId,
            orElse: () => services.first,
          );
    final addOns =
        catalog?.addOns.where((a) => booking.addOnIds.contains(a.id)).toList() ??
            <AddOn>[];

    final breakdown = (service == null || vehicle == null)
        ? null
        : ref.read(calculatePriceProvider).forVehicle(
              service: service,
              vehicle: vehicle,
              addOns: addOns,
              discountRate: booking.discountRate,
              multipliers: catalog?.multipliers,
            );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Revise seu pedido', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        WHCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SummaryRow(icon: PhosphorIcons.car, label: 'Veículo', value: vehicle?.displayName ?? '-'),
              const SizedBox(height: 12),
              _SummaryRow(icon: PhosphorIcons.sparkle, label: 'Serviço', value: service?.name ?? '-'),
              const SizedBox(height: 12),
              _SummaryRow(
                icon: PhosphorIcons.calendarBlank,
                label: 'Quando',
                value: booking.selectedTime == null
                    ? '-'
                    : Formatters.dateTime(booking.selectedTime!),
              ),
              const SizedBox(height: 12),
              _SummaryRow(
                icon: PhosphorIcons.mapPin,
                label: 'Endereço',
                value: address?.shortAddress ?? '-',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text('Cupom de desconto', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _couponController,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(hintText: 'BEMVINDO10'),
              ),
            ),
            const SizedBox(width: 10),
            WHButton(
              label: 'Aplicar',
              expanded: false,
              height: 52,
              loading: _checkingCoupon,
              onPressed: _applyCoupon,
            ),
          ],
        ),
        if (_couponMessage != null) ...[
          const SizedBox(height: 8),
          Text(
            _couponMessage!,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: booking.couponApplied ? AppColors.success : AppColors.error,
                ),
          ),
        ],
        const SizedBox(height: 24),
        Text('Forma de pagamento', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final method in PaymentMethod.values)
              ChoiceChip(
                label: Text(method.label),
                selected: booking.paymentMethod == method,
                onSelected: (_) => ref
                    .read(bookingControllerProvider.notifier)
                    .setPaymentMethod(method),
                selectedColor: AppColors.primary,
                labelStyle: TextStyle(
                  color: booking.paymentMethod == method
                      ? AppColors.white
                      : Theme.of(context).colorScheme.onSurface,
                ),
              ),
          ],
        ),
        const SizedBox(height: 24),
        if (breakdown != null) ...[
          WHCard(
            child: Column(
              children: [
                _PriceRow(label: 'Serviço', value: Formatters.currency(breakdown.servicePrice)),
                if (breakdown.addOnsTotal > 0)
                  _PriceRow(label: 'Adicionais', value: Formatters.currency(breakdown.addOnsTotal)),
                if (breakdown.discount > 0)
                  _PriceRow(
                    label: 'Desconto',
                    value: '- ${Formatters.currency(breakdown.discount)}',
                    highlightColor: AppColors.success,
                  ),
                const Divider(height: 24),
                _PriceRow(
                  label: 'Total',
                  value: Formatters.currency(breakdown.total),
                  bold: true,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.labelSmall),
              Text(value, style: Theme.of(context).textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.highlightColor,
  });

  final String label;
  final String value;
  final bool bold;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: bold ? FontWeight.w600 : null,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: highlightColor ?? (bold ? AppColors.primary : null),
                  fontWeight: bold ? FontWeight.w700 : null,
                ),
          ),
        ],
      ),
    );
  }
}
