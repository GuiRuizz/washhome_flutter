import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';

import '../../core/errors/app_exception.dart';
import '../../core/providers.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/wh_app_bar.dart';
import '../../core/widgets/wh_button.dart';
import '../../core/widgets/wh_card.dart';
import '../../core/widgets/wh_chip.dart';
import '../../core/widgets/wh_state_views.dart';
import '../../core/widgets/wh_text_field.dart';
import 'detail_repository.dart';

const _statusLabel = {'pending': 'Em análise', 'approved': 'Aprovada', 'rejected': 'Recusada'};
const _hourFields = ['opensAt', 'closesAt', 'drivers'];
const _fields = ['cnpj', 'brandName', 'zip', 'street', 'number', 'district', 'city', 'state', ..._hourFields];
/// Pickup weekdays: the digit is the weekday, 1 = Monday.
const _days = {'1': 'Seg', '2': 'Ter', '3': 'Qua', '4': 'Qui', '5': 'Sex', '6': 'Sáb'};
const _labels = {
  'cnpj': 'CNPJ',
  'brandName': 'Nome da marca',
  'zip': 'CEP da loja',
  'street': 'Rua',
  'number': 'Número',
  'district': 'Bairro',
  'city': 'Cidade',
  'state': 'UF',
  'opensAt': 'Busca carros das (HH:MM)',
  'closesAt': 'Até (HH:MM)',
  'drivers': 'Motoristas (carros buscados ao mesmo tempo)',
};

/// The Washer's detail shop: an active CNPJ of their own brand, approved by the team.
class DetailShopPage extends ConsumerStatefulWidget {
  const DetailShopPage({super.key});

  @override
  ConsumerState<DetailShopPage> createState() => _DetailShopPageState();
}

class _DetailShopPageState extends ConsumerState<DetailShopPage> {
  final _c = {for (final f in _fields) f: TextEditingController()}
    ..['opensAt']!.text = '08:00'
    ..['closesAt']!.text = '18:00'
    ..['drivers']!.text = '1';
  final _newService = TextEditingController();
  var _openDays = '123456';
  var _services = <String>[];
  bool _filled = false;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in _c.values) {
      c.dispose();
    }
    _newService.dispose();
    super.dispose();
  }

  Future<void> _fillCep() async {
    if (_c['zip']!.text.replaceAll(RegExp(r'\D'), '').length != 8) return;
    try {
      final info = await ref.read(addressRepositoryProvider).lookupCep(_c['zip']!.text);
      _c['street']!.text = info.street;
      _c['district']!.text = info.district;
      _c['city']!.text = info.city;
      _c['state']!.text = info.state;
    } catch (_) {
      // The Washer can still type the address.
    }
  }

  Future<void> _save() async {
    final body = <String, dynamic>{for (final f in _fields) f: _c[f]!.text.trim()};
    body['cnpj'] = (body['cnpj'] as String).replaceAll(RegExp(r'\D'), '');
    body['state'] = (body['state'] as String).toUpperCase();
    body.addAll(_settings());
    setState(() => _saving = true);
    try {
      // Best effort: the position sorts shops by distance for customers.
      try {
        final found = await Geocoding().locationFromAddress(
          '${body['street']}, ${body['number']}, ${body['city']}, ${body['state']}',
        );
        if (found.isNotEmpty) {
          body['lat'] = found.first.latitude;
          body['lng'] = found.first.longitude;
        }
      } catch (_) {}
      await ref.read(detailRepositoryProvider).saveShop(body);
      ref.invalidate(myDetailShopProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Loja enviada para análise')));
      }
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  /// Hours, drivers and options: what the shop changes at any time.
  Map<String, Object> _settings() => {
        'openDays': _openDays,
        'opensAt': _c['opensAt']!.text.trim(),
        'closesAt': _c['closesAt']!.text.trim(),
        'drivers': int.tryParse(_c['drivers']!.text.trim()) ?? 1,
        'services': _services,
      };

  void _addService() {
    final name = _newService.text.trim();
    if (name.length < 2) return;
    setState(() {
      if (!_services.any((s) => s.toLowerCase() == name.toLowerCase())) _services = [..._services, name];
      _newService.clear();
    });
  }

  Future<void> _saveSettings() async {
    setState(() => _saving = true);
    try {
      await ref.read(detailRepositoryProvider).saveSettings(_settings());
      ref.invalidate(myDetailShopProvider);
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Loja atualizada')));
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _field(String f) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: WHTextField(
          controller: _c[f],
          label: _labels[f],
          keyboardType: f == 'cnpj' || f == 'zip' || f == 'drivers' ? TextInputType.number : null,
          inputFormatters: f == 'state' ? [LengthLimitingTextInputFormatter(2)] : null,
          textCapitalization: f == 'state' ? TextCapitalization.characters : TextCapitalization.none,
          onChanged: f == 'zip' ? (_) => _fillCep() : null,
        ),
      );

  /// Pickup days and hours: in the sign-up form, and on their own once approved.
  List<Widget> _hours() => [
        for (final f in _hourFields) _field(f),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final d in _days.entries)
              WHChip(
                label: d.value,
                selected: _openDays.contains(d.key),
                onSelected: () => setState(() {
                  _openDays = _days.keys
                      .where((k) => k == d.key ? !_openDays.contains(k) : _openDays.contains(k))
                      .join();
                }),
              ),
          ],
        ),
        const SizedBox(height: 16),
        Text('Serviços que a loja faz', style: Theme.of(context).textTheme.titleMedium),
        Text('O cliente escolhe desta lista. O preço vem no seu orçamento.', style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final name in _services)
              InputChip(
                label: Text(name),
                onDeleted: () => setState(() => _services = _services.where((s) => s != name).toList()),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: WHTextField(
                controller: _newService,
                label: 'Novo serviço',
                hint: 'Ex.: Vitrificação de pintura',
              ),
            ),
            const SizedBox(width: 8),
            WHButton(label: 'Adicionar', expanded: false, style: WHButtonStyle.secondary, onPressed: _addService),
          ],
        ),
        const SizedBox(height: 16),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shop = ref.watch(myDetailShopProvider);
    return Scaffold(
      appBar: WHAppBar(title: 'Minha loja de detail'),
      body: switch (shop) {
        AsyncData(:final value) => _content(theme, value),
        AsyncError(:final error) => WHErrorState(message: '$error', onRetry: () => ref.invalidate(myDetailShopProvider)),
        _ => const WHLoadingState(),
      },
    );
  }

  Widget _content(ThemeData theme, DetailShop? shop) {
    if (shop != null && !_filled) {
      _filled = true;
      for (final f in _fields) {
        _c[f]!.text = shop.field(f);
      }
      _openDays = shop.field('openDays');
      _services = shop.services;
    }
    final locked = shop?.status == 'approved';
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
      children: [
        Text(
          'Com uma loja aprovada você recebe pedidos de detail: busca o carro, faz o serviço na loja e devolve.',
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        if (shop != null) ...[
          WHCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${shop.brandName} · ${_statusLabel[shop.status]}', style: theme.textTheme.titleMedium),
                Text('${shop.legalName} · CNAE ${shop.cnae}', style: theme.textTheme.bodySmall),
                Text(
                  'Busca carros: ${_days.entries.where((d) => shop.field('openDays').contains(d.key)).map((d) => d.value).join(', ')}'
                  ' · ${shop.field('opensAt')} às ${shop.field('closesAt')}',
                  style: theme.textTheme.bodySmall,
                ),
                if (shop.status == 'pending')
                  Text('O CNPJ está ativo. Falta a aprovação da equipe Wash Home.', style: theme.textTheme.bodySmall),
                if (shop.status == 'rejected')
                  Text(
                    'Recusada: ${shop.rejectReason ?? ''}. Corrija e envie de novo.',
                    style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error),
                  ),
                if (locked)
                  Text(
                    'Para mudar os outros dados de uma loja aprovada, fale com o suporte. '
                    'Horário, motoristas e serviços você muda abaixo.',
                    style: theme.textTheme.bodySmall,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
        if (!locked) ...[
          Text(
            'O CNPJ precisa estar ativo na Receita, ter o CNAE de serviços de lavagem e polimento de veículos e ser de uma marca sua.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          for (final f in _fields)
            if (!_hourFields.contains(f)) _field(f),
          ..._hours(),
          WHButton(label: shop == null ? 'Enviar para análise' : 'Enviar de novo', loading: _saving, onPressed: _save),
        ],
        if (locked) ...[
          ..._hours(),
          Text('Pedidos já feitos mantêm o horário e os serviços combinados.', style: theme.textTheme.bodySmall),
          const SizedBox(height: 12),
          WHButton(label: 'Salvar', loading: _saving, onPressed: _saveSettings),
        ],
      ],
    );
  }
}
