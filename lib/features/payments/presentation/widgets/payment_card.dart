import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart' as stripe;

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_chip.dart';

/// PaymentSheet only exists on Android and iOS.
bool get nativePaymentSheet =>
    !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

/// Opens Stripe's PaymentSheet; throws StripeException (Canceled when closed).
Future<void> presentPaymentSheet({required String clientSecret, required String publishableKey}) async {
  stripe.Stripe.publishableKey = publishableKey;
  await stripe.Stripe.instance.applySettings();
  await stripe.Stripe.instance.initPaymentSheet(
    paymentSheetParameters: stripe.SetupPaymentSheetParameters(
      paymentIntentClientSecret: clientSecret,
      merchantDisplayName: 'Wash Home',
    ),
  );
  await stripe.Stripe.instance.presentPaymentSheet();
}

/// Online payment of an order (card or Pix) with Stripe's native PaymentSheet.
/// The API creates the PaymentIntent; GET /orders/:id/payment syncs the result.
class PaymentCard extends ConsumerStatefulWidget {
  const PaymentCard({super.key, required this.order});

  final Order order;

  @override
  ConsumerState<PaymentCard> createState() => _PaymentCardState();
}

class _PaymentCardState extends ConsumerState<PaymentCard> {
  late PaymentMethod _method =
      widget.order.paymentMethod == PaymentMethod.creditCard ? PaymentMethod.creditCard : PaymentMethod.pix;
  bool _busy = false;
  String? _error;

  static const _open = {'pending', 'requires_action', 'processing'};

  Future<void> _pay() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final payments = ref.read(paymentRepositoryProvider);
    final orderId = widget.order.id;
    try {
      final intent = await payments.createIntent(orderId, _method);
      await presentPaymentSheet(clientSecret: intent.clientSecret, publishableKey: intent.publishableKey);
      // Stripe reports the result to the API asynchronously: poll for a while.
      for (var i = 0; i < 10; i++) {
        if (!_open.contains(await payments.paymentStatus(orderId))) break;
        await Future<void>.delayed(const Duration(seconds: 3));
      }
      await ref.read(orderRepositoryProvider).getOrder(orderId);
    } on stripe.StripeException catch (e) {
      if (e.error.code != stripe.FailureCode.Canceled) {
        _error = e.error.localizedMessage ?? 'Não foi possível concluir o pagamento.';
      }
    } on AppException catch (e) {
      _error = e.message;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final theme = Theme.of(context);
    if (order.paymentStatus == 'paid') {
      return WHCard(
        child: Row(
          children: [
            const Icon(Icons.check_circle, color: AppColors.success),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Pagamento confirmado · ${Formatters.currency(order.total, order.currency)} com ${order.paymentMethod.label}',
                style: theme.textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      );
    }
    if (!order.needsPayment) return const SizedBox.shrink();

    final native = nativePaymentSheet;
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text('Pagamento', style: theme.textTheme.titleMedium)),
              Text(Formatters.currency(order.total, order.currency), style: theme.textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            order.paymentStatus == 'processing'
                ? 'Pagamento em processamento.'
                : 'Pague agora para o pedido seguir para os Washers.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 14),
          if (!native)
            Text(
              'Para pagar, abra o pedido no app do celular ou no site.',
              style: theme.textTheme.bodySmall,
            )
          else ...[
            Wrap(
              spacing: 8,
              children: [
                for (final m in ref.read(paymentRepositoryProvider).getMethods(order.currency))
                  WHChip(
                    label: m.label,
                    selected: m == _method,
                    enabled: !_busy,
                    onSelected: () => setState(() => _method = m),
                  ),
              ],
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
            ],
            const SizedBox(height: 14),
            WHButton(
              label: _method == PaymentMethod.pix
                  ? 'Gerar Pix de ${Formatters.currency(order.total, order.currency)}'
                  : 'Pagar ${Formatters.currency(order.total, order.currency)}',
              icon: const Icon(Icons.lock, color: AppColors.white, size: 18),
              loading: _busy,
              onPressed: _pay,
            ),
            const SizedBox(height: 8),
            Text(
              'Pagamento processado com segurança pela Stripe.',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall,
            ),
          ],
        ],
      ),
    );
  }
}
