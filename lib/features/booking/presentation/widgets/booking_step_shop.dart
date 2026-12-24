import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../detail/detail_repository.dart';
import '../../../detail/detail_widgets.dart';
import '../booking_controller.dart';

/// Detail: the shops open at the pickup time and with no other pickup near it.
class BookingStepShop extends ConsumerWidget {
  const BookingStepShop({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingControllerProvider);
    final pickupAt = booking.selectedTime!;
    final key = (booking.addressId, pickupAt);
    final shops = ref.watch(detailShopsProvider(key));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Escolha a loja', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Lojas que buscam carros em ${Formatters.dateTime(pickupAt)} e estão com a agenda livre.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 16),
        switch (shops) {
          AsyncData(:final value) when value.isEmpty => const WHEmptyState(
              message: 'Nenhuma loja livre nesse horário. Volte e escolha outro.',
              icon: Icons.storefront_outlined,
            ),
          AsyncData(:final value) => Column(
              children: [
                for (final shop in value)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: WHCard(
                      onTap: () => ref.read(bookingControllerProvider.notifier).setShop(shop),
                      borderColor: shop.id == booking.shop?.id ? AppColors.primary : null,
                      child: ShopLine(shop: shop),
                    ),
                  ),
              ],
            ),
          AsyncError(:final error) =>
            WHErrorState(message: '$error', onRetry: () => ref.invalidate(detailShopsProvider(key))),
          _ => const WHLoadingState(),
        },
      ],
    );
  }
}
