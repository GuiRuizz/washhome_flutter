import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../booking_controller.dart';
import '../booking_quote.dart';
import '../../../../core/features/feature_flags.dart';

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

  void _removeCoupon() {
    ref.read(bookingControllerProvider.notifier).setCouponCode('');
    _couponController.clear();
    setState(() => _couponMessage = null);
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookingControllerProvider);
    final catalog = ref.watch(bookingCatalogProvider).value;
    final vehicles = ref.watch(vehiclesControllerProvider).value ?? <Vehicle>[];
    final address = ref.watch(bookingAddressProvider);
    final lines = bookingLines(booking, vehicles, catalog);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Revise seu pedido', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        WHCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final line in lines) ...[
                _SummaryRow(
                  icon: PhosphorIcons.car,
                  label: line.vehicle?.displayName ?? 'Veículo',
                  value: [
                    booking.detail ? 'Detail' : line.service?.name ?? '-',
                    ...line.addOns.map((a) => a.name),
                  ].join(' + '),
                ),
                const SizedBox(height: 12),
              ],
              _SummaryRow(
                icon: PhosphorIcons.calendarBlank,
                label: 'Quando',
                value: booking.onDemand
                    ? 'Agora (lavagem imediata)'
                    : booking.selectedTime == null
                        ? '-'
                        : Formatters.dateTime(booking.selectedTime!),
              ),
              const SizedBox(height: 12),
              _SummaryRow(
                icon: PhosphorIcons.mapPin,
                label: 'Endereço',
                value: address?.shortAddress ?? '-',
              ),
              if (booking.shop != null) ...[
                const SizedBox(height: 12),
                _SummaryRow(icon: PhosphorIcons.storefront, label: 'Loja', value: booking.shop!.brandName),
              ],
            ],
          ),
        ),
        if (booking.detail && booking.shop != null) ...[
          const SizedBox(height: 20),
          Text('O que você quer que seja feito', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final name in booking.shop!.services)
                FilterChip(
                  label: Text(name),
                  selected: booking.picked.contains(name),
                  onSelected: (_) => ref.read(bookingControllerProvider.notifier).togglePicked(name),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text('Escolha pelo menos um. O preço vem no orçamento da loja.', style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          TextFormField(
            initialValue: booking.notes,
            maxLines: 3,
            maxLength: 500,
            onChanged: ref.read(bookingControllerProvider.notifier).setNotes,
            decoration: const InputDecoration(
              labelText: 'Observações para a loja (opcional)',
              hintText: 'Ex.: risco na porta traseira',
            ),
          ),
          Text(
            'A loja manda o orçamento em até 10 minutos, com o cupom já descontado. '
            'Ele vale por 30 minutos: você aprova pagando.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
        if (ref.watch(featureOnProvider(Feature.coupons))) ...[
          const SizedBox(height: 20),
          Text('Cupom de desconto', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _couponController,
                  readOnly: booking.couponApplied,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(hintText: 'BEMVINDO10'),
                ),
              ),
              const SizedBox(width: 10),
              WHButton(
                label: booking.couponApplied ? 'Remover' : 'Aplicar',
                expanded: false,
                height: 52,
                loading: _checkingCoupon,
                onPressed: booking.couponApplied ? _removeCoupon : _applyCoupon,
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
        ],
        const SizedBox(height: 24),
        Text('Forma de pagamento', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final method in ref.read(paymentRepositoryProvider).getMethods(catalog?.currency ?? baseCurrency))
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
        if (!booking.detail)
          switch (ref.watch(orderQuoteProvider)) {
            AsyncData(value: final quote) => WHCard(
                child: Column(
                  children: [
                    for (final (i, price) in quote.items.indexed)
                      _PriceRow(
                        label: lines.elementAtOrNull(i)?.vehicle?.displayName ?? 'Carro',
                        value: Formatters.minor(price, quote.currency),
                      ),
                    if (quote.discountCents > 0)
                      _PriceRow(
                        label: 'Desconto',
                        value: '- ${Formatters.minor(quote.discountCents, quote.currency)}',
                        highlightColor: AppColors.success,
                      ),
                    const Divider(height: 24),
                    _PriceRow(
                      label: 'Total',
                      value: Formatters.minor(quote.totalCents, quote.currency),
                      bold: true,
                    ),
                  ],
                ),
              ),
            AsyncError(:final error) =>
              WHErrorState(message: '$error', onRetry: () => ref.invalidate(orderQuoteProvider)),
            _ => const WHLoadingState(),
          },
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
        Icon(icon, color: AppColors.primaryOn(context), size: 20),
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
                  color: highlightColor ?? (bold ? AppColors.primaryOn(context) : null),
                  fontWeight: bold ? FontWeight.w700 : null,
                ),
          ),
        ],
      ),
    );
  }
}
