import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/domain/entities/order.dart' show TimeSlot;
import '../../../../core/providers.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../../../../core/widgets/wh_state_views.dart';

import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_theme.dart';
import '../booking_controller.dart';

final timeSlotsProvider = FutureProvider.family<List<TimeSlot>, DateTime>((
  ref,
  date,
) {
  return ref.read(serviceRepositoryProvider).getTimeSlots(date);
});

class BookingStepDateTime extends ConsumerWidget {
  const BookingStepDateTime({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingControllerProvider);
    final today = DateTime(
      DateTime.now().year,
      DateTime.now().month,
      DateTime.now().day,
    );
    final days = List.generate(14, (index) => today.add(Duration(days: index)));
    final selectedDate = booking.selectedDate ?? days.first;
    final slots = ref.watch(timeSlotsProvider(selectedDate));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          booking.detail ? 'Quando a loja busca o carro?' : 'Quando você prefere?',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 6),
        Text(
          booking.detail
              ? 'A partir de 2 horas: a loja precisa orçar e você aprovar.'
              : 'Peça agora ou escolha um dia e um horário disponíveis.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (!booking.detail) ...[
          const SizedBox(height: 20),
          _OrderNowCard(
            selected: booking.onDemand,
            onTap: () => ref.read(bookingControllerProvider.notifier).setOnDemand(),
          ),
        ],
        const SizedBox(height: 20),
        Text(
          'Ou agende: próximos 14 dias',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 76,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final day = days[index];
              final selected = _sameDay(day, selectedDate);
              final weekday = DateFormat(
                'EEE',
                'pt_BR',
              ).format(day).replaceAll('.', '').substring(0, 3).toUpperCase();
              return SizedBox(
                width: 76, // square date tile: list height = tile width
                child: WHChip(
                  label: '${day.day}',
                  sublabel: weekday,
                  selected: selected,
                  onSelected: () =>
                      ref.read(bookingControllerProvider.notifier).setDate(day),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        Text('Horários', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        switch (slots) {
          AsyncData(:final value) => Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              // Past slots of today can't be booked.
              for (final slot in value.where(
                (s) => s.start.isAfter(DateTime.now().add(Duration(hours: booking.detail ? 2 : 0))),
              ))
                WHChip(
                  label: Formatters.time(slot.start),
                  enabled: slot.available,
                  selected:
                      !booking.onDemand &&
                      booking.selectedTime != null &&
                      slot.start == booking.selectedTime,
                  onSelected: () => ref
                      .read(bookingControllerProvider.notifier)
                      .setTime(slot.start),
                ),
            ],
          ),
          AsyncError(:final error) => WHErrorState(message: error.toString()),
          AsyncLoading() => const WHLoadingState(),
        },
        const SizedBox(height: 12),
        Text(
          'Horários indisponíveis aparecem desabilitados.',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ],
    );
  }

  bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

/// "Lavar agora": the main way to order, styled like the home hero card so it
/// reads as a button, not a label.
class _OrderNowCard extends StatelessWidget {
  const _OrderNowCard({required this.selected, required this.onTap});

  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppTheme.radiusCard);
    return Semantics(
      button: true,
      selected: selected,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.ink, AppColors.primaryDark],
          ),
          border: Border.all(color: selected ? AppColors.signal : Colors.transparent, width: 2),
          boxShadow: [
            BoxShadow(color: AppColors.ink.withValues(alpha: 0.25), blurRadius: 16, offset: const Offset(0, 6)),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(color: AppColors.signal, shape: BoxShape.circle),
                    child: const Icon(PhosphorIcons.lightning, color: AppColors.ink),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lavar agora',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppColors.white,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Chamamos os Washers disponíveis assim que o pagamento for confirmado. '
                          'Se ninguém aceitar em 5 minutos, o valor é estornado.',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: AppColors.white.withValues(alpha: 0.72),
                              ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.white : AppColors.signal,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      selected ? PhosphorIcons.check : PhosphorIcons.arrowRight,
                      color: AppColors.ink,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
