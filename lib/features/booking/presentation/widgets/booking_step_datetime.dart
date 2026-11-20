import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/domain/entities/order.dart' show TimeSlot;
import '../../../../core/providers.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../booking_controller.dart';

final timeSlotsProvider =
    FutureProvider.family<List<TimeSlot>, DateTime>((ref, date) {
  return ref.read(serviceRepositoryProvider).getTimeSlots(date);
});

class BookingStepDateTime extends ConsumerWidget {
  const BookingStepDateTime({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(bookingControllerProvider);
    final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    final days = List.generate(14, (index) => today.add(Duration(days: index)));
    final selectedDate = booking.selectedDate ?? days.first;
    final slots = ref.watch(timeSlotsProvider(selectedDate));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Quando você prefere?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 6),
        Text(
          'Escolha um dia e um horário disponíveis.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 20),
        Text('Próximos 14 dias', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 12),
        SizedBox(
          height: 78,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final day = days[index];
              final selected = _sameDay(day, selectedDate);
              final weekday = DateFormat('EEE', 'pt_BR')
                  .format(day)
                  .replaceAll('.', '')
                  .substring(0, 3)
                  .toUpperCase();
              return SizedBox(
                width: 68,
                child: WHChip(
                  label: '${day.day} $weekday',
                  selected: selected,
                  onSelected: () => ref
                      .read(bookingControllerProvider.notifier)
                      .setDate(day),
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
                for (final slot in value)
                  WHChip(
                    label: Formatters.time(slot.start),
                    enabled: slot.available,
                    selected: booking.selectedTime != null &&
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
