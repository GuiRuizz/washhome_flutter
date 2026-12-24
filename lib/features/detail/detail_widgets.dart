import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/domain/entities/enums.dart';
import '../../core/domain/entities/order.dart';
import '../../core/domain/entities/vehicle.dart';
import '../../core/errors/app_exception.dart';
import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../core/widgets/wh_button.dart';
import '../../core/widgets/wh_card.dart';
import '../../core/widgets/wh_text_field.dart';
import '../orders/presentation/widgets/response_deadline.dart';
import '../washer/presentation/washer_providers.dart';
import 'detail_repository.dart';

void _toast(BuildContext context, String text) =>
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

Future<bool> _confirm(BuildContext context, String title, String body, String action) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Voltar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(action)),
        ],
      ),
    ) ??
    false;

class ShopLine extends StatelessWidget {
  const ShopLine({super.key, required this.shop});

  final DetailShopCard shop;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final km = shop.distanceKm;
    return Row(
      children: [
        const Icon(Icons.storefront_outlined, color: AppColors.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(shop.brandName, style: theme.textTheme.titleSmall),
              Text(
                '${shop.district}, ${shop.city} - ${shop.state}${km != null ? ' · ${km.toStringAsFixed(1)} km' : ''}',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

const _customerMessage = {
  OrderStatus.quoteRequested: 'A loja está analisando o seu pedido para enviar o orçamento.',
  OrderStatus.quoted: 'Confira o orçamento. Para aprovar, pague logo abaixo.',
  OrderStatus.accepted: 'Orçamento aprovado. A loja vai buscar o carro no horário combinado.',
  OrderStatus.pickingUp: 'A loja está a caminho para buscar o carro.',
  OrderStatus.atShop: 'O carro está na loja, em serviço.',
  OrderStatus.delivering: 'O carro está voltando para você. Confira e passe o código de conclusão.',
};

/// Shop, quote and the customer's actions on a detail order.
class DetailCustomerCard extends ConsumerStatefulWidget {
  const DetailCustomerCard({super.key, required this.order});

  final Order order;

  @override
  ConsumerState<DetailCustomerCard> createState() => _DetailCustomerCardState();
}

class _DetailCustomerCardState extends ConsumerState<DetailCustomerCard> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action, String done) async {
    setState(() => _busy = true);
    try {
      await action();
      await ref.read(orderRepositoryProvider).getOrder(widget.order.id);
      if (mounted) _toast(context, done);
    } on AppException catch (e) {
      if (mounted) _toast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    if (!o.isDetail) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final quoted = o.status != OrderStatus.quoteRequested && o.total > 0;
    final canCancel = {OrderStatus.quoteRequested, OrderStatus.quoted, OrderStatus.accepted}.contains(o.status);
    final canTakeBack = o.status == OrderStatus.pickingUp || o.status == OrderStatus.atShop;
    final message = o.returnRequestedAt != null && o.status == OrderStatus.delivering
        ? 'Você pediu o carro de volta. A loja está trazendo o carro; passe o código de conclusão na entrega.'
        : _customerMessage[o.status];

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: WHCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (o.shop != null) ShopLine(shop: o.shop!),
            if (message != null) ...[const SizedBox(height: 12), Text(message, style: theme.textTheme.bodyMedium)],
            ResponseDeadline(order: o),
            if (quoted) ...[
              const SizedBox(height: 12),
              for (final item in o.items)
                _row(theme, [item.vehicle.displayName, ...item.addOns.map((a) => a.name)].join(' + '),
                    Formatters.currency(item.price)),
              if (o.discount > 0) _row(theme, 'Desconto', '- ${Formatters.currency(o.discount)}'),
              _row(theme, 'Total', Formatters.currency(o.total), bold: true),
              if (o.quoteNotes != null) ...[const SizedBox(height: 8), Text(o.quoteNotes!, style: theme.textTheme.bodySmall)],
              if (o.quoteDays != null)
                Text('Devolução em até ${o.quoteDays} dia(s) depois da busca.', style: theme.textTheme.bodySmall),
            ],
            if (canCancel) ...[
              const SizedBox(height: 12),
              WHButton(
                label: o.status == OrderStatus.quoted ? 'Recusar orçamento' : 'Cancelar pedido',
                style: WHButtonStyle.destructive,
                loading: _busy,
                onPressed: () async {
                  final ok = await _confirm(
                    context,
                    'Cancelar pedido?',
                    o.paymentStatus == 'paid'
                        ? 'O valor volta integralmente pela mesma forma de pagamento.'
                        : 'Nada foi cobrado.',
                    'Cancelar pedido',
                  );
                  if (ok) await _run(() => ref.read(trackingRepositoryProvider).cancelOrder(o.id), 'Pedido cancelado');
                },
              ),
            ],
            if (canTakeBack) ...[
              const SizedBox(height: 12),
              WHButton(
                label: 'Pedir o carro de volta',
                style: WHButtonStyle.secondary,
                loading: _busy,
                onPressed: () async {
                  final ok = await _confirm(
                    context,
                    'Pedir o carro de volta?',
                    'A loja vai devolver o carro no seu endereço. O serviço não será concluído e não há reembolso: o valor pago fica com a loja.',
                    'Pedir de volta',
                  );
                  if (ok) {
                    await _run(() => ref.read(detailRepositoryProvider).requestReturn(o.id), 'A loja vai devolver o carro');
                  }
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _row(ThemeData theme, String label, String value, {bool bold = false}) {
    final style = bold ? theme.textTheme.titleSmall : theme.textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [Expanded(child: Text(label, style: style)), Text(value, style: style)],
      ),
    );
  }
}

/// The shop's quote: what it wants to receive for each car, the work and the days.
class QuoteForm extends ConsumerStatefulWidget {
  const QuoteForm({super.key, required this.order});

  final Order order;

  @override
  ConsumerState<QuoteForm> createState() => _QuoteFormState();
}

class _QuoteFormState extends ConsumerState<QuoteForm> {
  late final _amounts = {for (final item in widget.order.items) item.id: TextEditingController()};
  final _notes = TextEditingController();
  final _days = TextEditingController(text: '2');
  bool _busy = false;

  @override
  void dispose() {
    for (final c in _amounts.values) {
      c.dispose();
    }
    _notes.dispose();
    _days.dispose();
    super.dispose();
  }

  int? _cents(String text) {
    final value = double.tryParse(text.replaceAll('.', '').replaceAll(',', '.'));
    return value == null || value <= 0 ? null : (value * 100).round();
  }

  Future<void> _send() async {
    final amounts = {for (final e in _amounts.entries) e.key: _cents(e.value.text)};
    if (amounts.values.any((v) => v == null)) return _toast(context, 'Informe o valor de cada carro.');
    if (_notes.text.trim().length < 3) return _toast(context, 'Descreva o que será feito.');
    await _act(
      () => ref.read(detailRepositoryProvider).quote(
            widget.order.id,
            amounts.map((k, v) => MapEntry(k, v!)),
            _notes.text.trim(),
            int.tryParse(_days.text) ?? 1,
          ),
      'Orçamento enviado',
    );
  }

  Future<void> _decline() async {
    final reason = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Recusar pedido'),
        content: TextField(controller: reason, decoration: const InputDecoration(labelText: 'Motivo')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Voltar')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Recusar')),
        ],
      ),
    );
    final text = reason.text.trim();
    reason.dispose();
    if (ok != true || !mounted) return;
    if (text.length < 3) return _toast(context, 'Informe o motivo.');
    await _act(() => ref.read(detailRepositoryProvider).decline(widget.order.id, text), 'Pedido recusado');
  }

  Future<void> _act(Future<Order> Function() action, String done) async {
    setState(() => _busy = true);
    try {
      await action();
      if (!mounted) return;
      refreshWasher(ref, widget.order.id);
      _toast(context, done);
    } on AppException catch (e) {
      if (mounted) _toast(context, e.message);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    final theme = Theme.of(context);
    final money = [FilteringTextInputFormatter.allow(RegExp(r'[\d.,]'))];
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Orçamento', style: theme.textTheme.titleMedium),
          Text('Informe quanto você quer receber por carro, já com a busca e a devolução.', style: theme.textTheme.bodySmall),
          ResponseDeadline(order: o, washer: true),
          if (o.items.isNotEmpty) const SizedBox(height: 12),
          for (final item in o.items) ...[
            WHTextField(
              controller: _amounts[item.id],
              label: [
                '${item.vehicle.displayName} · ${item.vehicle.plate}',
                ...item.addOns.map((a) => a.name),
              ].join(' + '),
              hint: '0,00',
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: money,
            ),
            const SizedBox(height: 12),
          ],
          WHTextField(
            controller: _days,
            label: 'Prazo de devolução (dias)',
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(2)],
          ),
          const SizedBox(height: 12),
          WHTextField(controller: _notes, label: 'O que será feito', maxLines: 3),
          if (o.hasCoupon) ...[
            const SizedBox(height: 8),
            Text(
              'O cliente usa um cupom de desconto: o valor que você recebe diminui na mesma proporção.',
              style: theme.textTheme.bodySmall?.copyWith(color: AppColors.warning),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: WHButton(label: 'Recusar', style: WHButtonStyle.destructive, onPressed: _busy ? null : _decline),
              ),
              const SizedBox(width: 12),
              Expanded(child: WHButton(label: 'Enviar', loading: _busy, onPressed: _send)),
            ],
          ),
        ],
      ),
    );
  }
}
