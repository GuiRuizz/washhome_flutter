import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_stepper.dart';
import '../../../services/presentation/widgets/service_car_viewer.dart';
import '../../../vehicles/presentation/vehicles_controller.dart';
import '../booking_controller.dart';
import '../../domain/entities/booking_state.dart';
import '../widgets/booking_step_address.dart';
import '../widgets/booking_step_datetime.dart';
import '../widgets/booking_step_service.dart';
import '../widgets/booking_step_shop.dart';
import '../widgets/booking_step_summary.dart';
import '../widgets/booking_step_vehicle.dart';
import '../../../../core/features/feature_flags.dart';

class BookingPage extends ConsumerStatefulWidget {
  const BookingPage({super.key, this.repeatOrder, this.detail = false});

  /// Pedido anterior usado pelo fluxo "Repetir pedido".
  final Order? repeatOrder;

  /// Starts with "Detail com orçamento" picked.
  final bool detail;

  @override
  ConsumerState<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends ConsumerState<BookingPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final repeatOrder = widget.repeatOrder;
      if (repeatOrder != null) {
        ref.read(bookingControllerProvider.notifier).prefillFromOrder(repeatOrder);
      } else {
        ref
            .read(bookingControllerProvider.notifier)
            .reset(detail: widget.detail && ref.read(featureOnProvider(Feature.detail)));
      }
    });
  }

  Widget _stepFor(BookingState booking) => switch (booking.step) {
        0 => const BookingStepVehicle(),
        1 => const BookingStepService(),
        2 => const BookingStepAddress(),
        3 => const BookingStepDateTime(),
        4 when booking.detail => const BookingStepShop(),
        _ => const BookingStepSummary(),
      };

  /// The car being set up in the service step, acting out the chosen service.
  Widget _serviceCar(BookingState booking) {
    final car = booking.cars.elementAtOrNull(booking.activeCar) ?? booking.cars.firstOrNull;
    final vehicle = ref
        .watch(vehiclesControllerProvider)
        .value
        ?.where((v) => v.id == car?.vehicleId)
        .firstOrNull;
    return ServiceCarViewer(
      serviceId: car?.serviceId,
      vehicleType: vehicle?.type ?? VehicleType.hatch,
      // the viewer takes "#rrggbb" or a colour name
      vehicleColor: (vehicle?.colorHex.isNotEmpty ?? false) ? vehicle!.colorHex : vehicle?.color ?? '',
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: AppColors.error,
        ),
      );
  }

  Future<void> _confirm() async {
    final detail = ref.read(bookingControllerProvider).detail;
    try {
      final order = await ref.read(bookingControllerProvider.notifier).confirm();
      if (!mounted) return;
      ref.read(bookingControllerProvider.notifier).reset();
      context.go(detail ? '/orders/${order.id}' : '/booking/success/${order.id}');
    } catch (error) {
      if (!mounted) return;
      // Detail errors say what to change (shop busy, outside its hours...).
      _showMessage(detail && error is AppException
          ? error.message
          : 'Não foi possível confirmar o pedido. Tente novamente.');
    }
  }

  void _next() {
    final error = ref.read(bookingControllerProvider.notifier).next();
    if (error != null) _showMessage(error);
  }

  @override
  Widget build(BuildContext context) {
    final booking = ref.watch(bookingControllerProvider);
    final controller = ref.read(bookingControllerProvider.notifier);
    final isLast = booking.step == controller.stepCount - 1;

    return Scaffold(
      appBar: WHAppBar(
        title: 'Solicitar lavagem',
        onBack: () {
          if (booking.step > 0) {
            controller.previous();
          } else {
            context.go('/home');
          }
        },
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: WHStepper(
                current: booking.step,
                total: controller.stepCount,
                labels: controller.stepLabels,
              ),
            ),
            if (booking.step == 1 && ref.watch(featureOnProvider(Feature.service3d)))
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                child: _serviceCar(booking),
              ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
                child: _stepFor(booking),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border(
                  top: BorderSide(
                    color: Theme.of(context).dividerColor,
                    width: 1,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
                child: Row(
                  children: [
                    if (booking.step > 0) ...[
                      WHButton(
                        label: 'Voltar',
                        style: WHButtonStyle.secondary,
                        expanded: false,
                        onPressed: booking.submitting ? null : controller.previous,
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: WHButton(
                        label: !isLast
                            ? 'Continuar'
                            : booking.detail
                                ? 'Pedir orçamento'
                                : 'Confirmar pedido',
                        icon: isLast
                            ? Icon(PhosphorIcons.check, color: AppColors.white)
                            : Icon(PhosphorIcons.arrowRight, color: AppColors.white),
                        loading: booking.submitting,
                        onPressed: booking.submitting
                            ? null
                            : isLast
                                ? _confirm
                                : _next,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
