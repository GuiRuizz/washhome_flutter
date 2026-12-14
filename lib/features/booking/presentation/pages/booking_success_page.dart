import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../../core/domain/entities/order.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_gradients.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../orders/presentation/orders_stream.dart';

class BookingSuccessPage extends ConsumerStatefulWidget {
  const BookingSuccessPage({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<BookingSuccessPage> createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends ConsumerState<BookingSuccessPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animation;
  late final Animation<double> _scale;
  late final Animation<double> _fade;
  Timer? _redirectTimer;

  @override
  void initState() {
    super.initState();
    _animation = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _scale = CurvedAnimation(parent: _animation, curve: Curves.elasticOut);
    _fade = CurvedAnimation(parent: _animation, curve: Curves.easeOut);

    // O fluxo pede para redirecionar ao acompanhamento após a confirmação.
    _redirectTimer = Timer(const Duration(seconds: 4), _goToTracking);
  }

  @override
  void dispose() {
    _redirectTimer?.cancel();
    _animation.dispose();
    super.dispose();
  }

  void _goToTracking() {
    _redirectTimer?.cancel();
    if (mounted) context.go('/tracking/${widget.orderId}');
  }

  void _goHome() {
    _redirectTimer?.cancel();
    if (mounted) context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final orderAsync = ref.watch(orderDetailsProvider(widget.orderId));
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return PopScope<void>(
      canPop: false,
      onPopInvokedWithResult: (_, _) => _goHome(),
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primary.withValues(alpha: isDark ? 0.22 : 0.12),
                Theme.of(context).scaffoldBackgroundColor,
              ],
            ),
          ),
          child: SafeArea(
            child: orderAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Não foi possível carregar o pedido.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 16),
                      WHButton(label: 'Voltar ao início', onPressed: _goHome),
                    ],
                  ),
                ),
              ),
              data: (order) {
                if (order == null) {
                  return Center(
                    child: WHButton(label: 'Voltar ao início', onPressed: _goHome),
                  );
                }
                return _buildContent(context, order);
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Order order) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 56),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FadeTransition(
                  opacity: _fade,
                  child: ScaleTransition(
                    scale: _scale,
                    child: Container(
                      width: 128,
                      height: 128,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppGradients.metal,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.28),
                            blurRadius: 28,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Icon(
                        PhosphorIcons.check,
                        size: 68,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                FadeTransition(
                  opacity: _fade,
                  child: Text(
                    'Pedido confirmado!',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
                const SizedBox(height: 10),
                FadeTransition(
                  opacity: _fade,
                  child: Text(
                    order.needsPayment
                        ? 'Conclua o pagamento para chamarmos os Washers.'
                        : 'Já avisamos os Washers. Acompanhe tudo por aqui.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).textTheme.bodySmall?.color,
                        ),
                  ),
                ),
                const SizedBox(height: 28),
                FadeTransition(
                  opacity: _fade,
                  child: _OrderSummaryCard(order: order),
                ),
                const SizedBox(height: 32),
                FadeTransition(
                  opacity: _fade,
                  child: WHButton(
                    label: 'Acompanhar pedido',
                    icon: Icon(
                      PhosphorIcons.mapPin,
                      color: AppColors.white,
                      size: 18,
                    ),
                    onPressed: _goToTracking,
                  ),
                ),
                const SizedBox(height: 8),
                FadeTransition(
                  opacity: _fade,
                  child: TextButton(
                    onPressed: _goHome,
                    child: const Text('Voltar ao início'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  const _OrderSummaryCard({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        children: [
          _row(context, 'Pedido', order.id),
          const SizedBox(height: 12),
          _row(context, 'Serviço', order.title),
          const SizedBox(height: 12),
          _row(context, order.items.length > 1 ? 'Carros' : 'Carro', order.vehiclesLabel),
          const SizedBox(height: 12),
          _row(context, 'Quando', order.isOnDemand ? 'Agora' : Formatters.dateTime(order.scheduledAt)),
          const Divider(height: 24),
          _row(context, 'Total', Formatters.currency(order.total), bold: true),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, String label, String value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Theme.of(context).textTheme.bodySmall?.color,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: bold ? AppColors.primaryDark : null,
            ),
          ),
        ),
      ],
    );
  }
}
