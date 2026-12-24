import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';

/// While an order waits for a Washer: the on-demand countdown (5 min) or the
/// deadline for the Washer to confirm a scheduled one.
class ResponseDeadline extends StatefulWidget {
  const ResponseDeadline({super.key, required this.order, this.washer = false});

  final Order order;
  final bool washer;

  @override
  State<ResponseDeadline> createState() => _ResponseDeadlineState();
}

class _ResponseDeadlineState extends State<ResponseDeadline> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (widget.order.isOnDemand || widget.order.isDetail) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) => setState(() {}));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final respondBy = order.respondBy;
    const waiting = {OrderStatus.requested, OrderStatus.quoteRequested, OrderStatus.quoted};
    if (!waiting.contains(order.status) || respondBy == null) return const SizedBox.shrink();

    final left = respondBy.difference(DateTime.now());
    final secs = left.isNegative ? 0 : left.inSeconds;
    final clock = '${secs ~/ 60}:${(secs % 60).toString().padLeft(2, '0')}';
    final text = order.isDetail
        ? order.status == OrderStatus.quoteRequested
            ? widget.washer
                ? 'Envie o orçamento em $clock'
                : 'A loja tem $clock para enviar o orçamento'
            : widget.washer
                ? 'O cliente tem $clock para aprovar'
                : 'Orçamento válido por $clock'
        : order.isOnDemand
        ? widget.washer
            ? 'Lavagem imediata · aceite em $clock'
            : order.paymentStatus != 'paid'
                ? 'Conclua o pagamento em $clock para chamarmos um Washer'
                : 'Procurando um Washer · $clock'
        : widget.washer
            ? 'Confirme até ${Formatters.dateTime(respondBy)}'
            : 'O Washer tem até ${Formatters.dateTime(respondBy)} para confirmar';

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          const Icon(Icons.schedule, size: 16, color: AppColors.warning),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.warning,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
