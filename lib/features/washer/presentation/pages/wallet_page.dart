import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../../../core/widgets/wh_chip.dart';
import '../../../../core/widgets/wh_section_header.dart';
import '../../../../core/widgets/wh_state_views.dart';
import '../../../services/presentation/widgets/country_field.dart';
import '../../domain/washer_models.dart';
import '../washer_providers.dart';
import '../../../../core/features/feature_flags.dart';
import 'package:go_router/go_router.dart';

String _cents(int value, [String currency = baseCurrency]) => Formatters.minor(value, currency);

/// "1.234,56" → 123456; 0 when it isn't a number.
int parseCents(String text) =>
    ((double.tryParse(text.replaceAll('.', '').replaceAll(',', '.')) ?? 0) * 100).round();

class WalletPage extends ConsumerWidget {
  const WalletPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(walletProvider);
    return Scaffold(
      appBar: WHAppBar(title: 'Carteira', showBack: false),
      body: switch (wallet) {
        AsyncData(:final value) => RefreshIndicator(
            onRefresh: () async => ref.invalidate(walletProvider),
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 12, 20, 32 + MediaQuery.paddingOf(context).bottom),
              children: [
                const _GoalsCard(),
                const SizedBox(height: 16),
                _Country(country: value.country),
                for (final balance in value.otherBalances) ...[
                  _OtherBalance(balance: balance),
                  const SizedBox(height: 16),
                ],
                if (value.country == baseCountry || value.hasPixKey) _PixKeyCard(wallet: value),
                if (value.hasPixKey) ...[
                  const SizedBox(height: 16),
                  _Balances(wallet: value),
                  const SizedBox(height: 16),
                  if (ref.watch(featureOnProvider(Feature.walletPayouts)))
                    _Withdraw(wallet: value)
                  else
                    const WHCard(
                      child: Text(
                        'Os saques avulsos estão pausados no momento. O repasse automático continua na data acima.',
                      ),
                    ),
                ],
                const SizedBox(height: 24),
                _Statement(wallet: value),
              ],
            ),
          ),
        AsyncError(:final error) => WHErrorState(message: '$error', onRetry: () => ref.invalidate(walletProvider)),
        _ => const WHLoadingState(),
      },
    );
  }
}

/// Where the Washer works; shows while there is a country to pick.
class _Country extends ConsumerWidget {
  const _Country({required this.country});

  final String country;

  @override
  Widget build(BuildContext context, WidgetRef ref) => CountryField(
        value: country,
        label: 'País onde você trabalha',
        hint: country == baseCountry
            ? 'Você só vê pedidos deste país.'
            : 'Você só vê pedidos deste país. Fora do Brasil não é preciso ter chave Pix.',
        padding: const EdgeInsets.only(bottom: 16),
        onChanged: (code) async {
          final messenger = ScaffoldMessenger.of(context);
          try {
            await ref.read(washerRepositoryProvider).setCountry(code);
            messenger.showSnackBar(const SnackBar(content: Text('País alterado.')));
          } on AppException catch (e) {
            messenger.showSnackBar(SnackBar(content: Text(e.message)));
          }
          if (context.mounted) refreshWasher(ref);
        },
      );
}

class _OtherBalance extends StatelessWidget {
  const _OtherBalance({required this.balance});

  final CurrencyBalance balance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Disponível em ${balance.currency}', style: theme.textTheme.bodySmall),
          const SizedBox(height: 6),
          Text(_cents(balance.availableCents, balance.currency), style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            [
              if (balance.pendingCents > 0) 'Mais ${_cents(balance.pendingCents, balance.currency)} a liberar.',
              'Toda quarta, a equipe envia este valor para você.',
            ].join(' '),
            style: theme.textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

class _PixKeyCard extends StatefulWidget {
  const _PixKeyCard({required this.wallet});

  final WalletSummary wallet;

  @override
  State<_PixKeyCard> createState() => _PixKeyCardState();
}

class _PixKeyCardState extends State<_PixKeyCard> {
  late bool _editing = !widget.wallet.hasPixKey;

  @override
  Widget build(BuildContext context) {
    final wallet = widget.wallet;
    final theme = Theme.of(context);
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Chave Pix', style: theme.textTheme.titleMedium),
          if (!wallet.hasPixKey) ...[
            const SizedBox(height: 8),
            Text(
              'Cadastre sua chave Pix para ficar disponível, aceitar serviços e receber seus ganhos.',
              style: theme.textTheme.bodySmall?.copyWith(color: AppColors.warning),
            ),
          ],
          const SizedBox(height: 12),
          if (_editing)
            _PixKeyForm(replacing: wallet.hasPixKey, onDone: () => setState(() => _editing = false))
          else
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${pixKeyTypeLabel[wallet.pixKeyType] ?? ''} · ${wallet.pixKey}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                TextButton(onPressed: () => setState(() => _editing = true), child: const Text('Trocar chave')),
              ],
            ),
        ],
      ),
    );
  }
}

class _PixKeyForm extends ConsumerStatefulWidget {
  const _PixKeyForm({required this.replacing, required this.onDone});

  final bool replacing;
  final VoidCallback onDone;

  @override
  ConsumerState<_PixKeyForm> createState() => _PixKeyFormState();
}

class _PixKeyFormState extends ConsumerState<_PixKeyForm> {
  static const _hints = {
    'cpf': ('000.000.000-00', TextInputType.number),
    'cnpj': ('00.000.000/0000-00', TextInputType.number),
    'email': ('voce@exemplo.com', TextInputType.emailAddress),
    'phone': ('(11) 91234-5678', TextInputType.phone),
    'random': ('123e4567-e89b-12d3-a456-426614174000', TextInputType.text),
  };

  String _type = 'cpf';
  final _key = TextEditingController();
  final _password = TextEditingController();
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _key.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_key.text.trim().isEmpty || _password.text.isEmpty) {
      return setState(() => _error = 'Informe a chave e a sua senha.');
    }
    if (widget.replacing && !await _confirmReplace()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      // The API validates and normalizes the key (CPF/CNPJ digits, phone +55...).
      await ref
          .read(washerRepositoryProvider)
          .setPixKey(keyType: _type, key: _key.text.trim(), password: _password.text);
      refreshWasher(ref);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(widget.replacing ? 'Chave Pix trocada.' : 'Chave Pix cadastrada. Agora você pode ficar disponível.'),
      ));
      widget.onDone();
    } on AppException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<bool> _confirmReplace() async =>
      await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Trocar a chave Pix?'),
          content: Text(
            'Os próximos repasses e saques irão para a nova chave (${pixKeyTypeLabel[_type]} · ${_key.text.trim()}). '
            'Saques já enviados não mudam.',
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Voltar')),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Confirmar troca')),
          ],
        ),
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    final (hint, keyboard) = _hints[_type]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final type in pixKeyTypeLabel.keys)
              WHChip(
                label: pixKeyTypeLabel[type]!,
                selected: type == _type,
                onSelected: () => setState(() => _type = type),
              ),
          ],
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _key,
          keyboardType: keyboard,
          maxLength: 140,
          decoration: InputDecoration(labelText: 'Chave', hintText: hint, counterText: ''),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _password,
          obscureText: true,
          autofillHints: const [AutofillHints.password],
          decoration: const InputDecoration(
            labelText: 'Sua senha',
            helperText: 'Pedimos a senha para proteger para onde vai o seu dinheiro.',
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 8),
          Text(_error!, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.error)),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            if (widget.replacing)
              TextButton(onPressed: _saving ? null : widget.onDone, child: const Text('Cancelar')),
            const Spacer(),
            WHButton(
              label: widget.replacing ? 'Trocar chave' : 'Cadastrar chave',
              expanded: false,
              height: 48,
              loading: _saving,
              onPressed: _save,
            ),
          ],
        ),
      ],
    );
  }
}

class _Balances extends StatelessWidget {
  const _Balances({required this.wallet});

  final WalletSummary wallet;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget tile(String label, String value, [String? note]) => Expanded(
          child: WHCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: theme.textTheme.bodySmall),
                const SizedBox(height: 6),
                Text(value, style: theme.textTheme.titleLarge),
                if (note != null) ...[
                  const SizedBox(height: 4),
                  Text(note, style: theme.textTheme.labelSmall),
                ],
              ],
            ),
          ),
        );
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            tile('Disponível para saque', _cents(wallet.availableCents)),
            const SizedBox(width: 12),
            tile('A liberar', _cents(wallet.pendingCents), 'Cada serviço é liberado 7 dias após a conclusão.'),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            tile(
              'Repasse automático',
              Formatters.date(wallet.nextAutoPayoutAt),
              'Toda quarta, o disponível vai para sua chave Pix, sem taxa.',
            ),
          ],
        ),
      ],
    );
  }
}

class _Withdraw extends ConsumerStatefulWidget {
  const _Withdraw({required this.wallet});

  final WalletSummary wallet;

  @override
  ConsumerState<_Withdraw> createState() => _WithdrawState();
}

class _WithdrawState extends ConsumerState<_Withdraw> {
  final _amount = TextEditingController();
  // One key per withdrawal: a retried request (double tap, flaky network) is one withdrawal.
  String _idempotencyKey = ApiClient.idempotencyKey();

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  String? get _error {
    final cents = parseCents(_amount.text);
    final w = widget.wallet;
    if (_amount.text.isEmpty) return null;
    if (cents < w.minWithdrawalCents) return 'O saque mínimo é de ${_cents(w.minWithdrawalCents)}.';
    if (cents > w.availableCents) return 'Valor maior que o disponível.';
    return null;
  }

  Future<void> _confirm() async {
    final amountCents = parseCents(_amount.text);
    final payout = await showDialog<WalletPayout>(
      context: context,
      builder: (_) => _ConfirmWithdraw(
        wallet: widget.wallet,
        amountCents: amountCents,
        idempotencyKey: _idempotencyKey,
      ),
    );
    if (payout == null || !mounted) return;
    _idempotencyKey = ApiClient.idempotencyKey();
    _amount.clear();
    refreshWasher(ref);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saque de ${_cents(payout.netCents)} solicitado para sua chave Pix.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = widget.wallet;
    final theme = Theme.of(context);
    final error = _error;
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Sacar agora', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            w.freeWithdrawalsLeft > 0
                ? 'Você tem ${w.freeWithdrawalsLeft} de ${w.freeWithdrawalsPerWeek} saques grátis nesta semana (quarta a terça).'
                : 'Você já usou os ${w.freeWithdrawalsPerWeek} saques grátis desta semana: os próximos têm taxa de '
                    '${w.withdrawalFeePercent}%. O repasse de quarta continua grátis.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d,.]'))],
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: 'Valor (R\$)',
              hintText: '0,00',
              errorText: error,
              helperText: 'Mínimo ${_cents(w.minWithdrawalCents)} · disponível ${_cents(w.availableCents)}',
            ),
          ),
          const SizedBox(height: 12),
          WHButton(
            label: 'Continuar',
            height: 48,
            onPressed: error == null && parseCents(_amount.text) > 0 ? _confirm : null,
          ),
        ],
      ),
    );
  }
}

/// Shows the API's fee preview and requests the payout; pops the payout.
class _ConfirmWithdraw extends ConsumerStatefulWidget {
  const _ConfirmWithdraw({required this.wallet, required this.amountCents, required this.idempotencyKey});

  final WalletSummary wallet;
  final int amountCents;
  final String idempotencyKey;

  @override
  ConsumerState<_ConfirmWithdraw> createState() => _ConfirmWithdrawState();
}

class _ConfirmWithdrawState extends ConsumerState<_ConfirmWithdraw> {
  late final Future<PayoutPreview> _preview = ref.read(washerRepositoryProvider).payoutPreview(widget.amountCents);
  bool _sending = false;
  String? _error;

  Future<void> _request() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      final payout =
          await ref.read(washerRepositoryProvider).requestPayout(widget.amountCents, widget.idempotencyKey);
      if (mounted) Navigator.of(context).pop(payout);
    } on AppException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      title: const Text('Confirmar saque'),
      content: FutureBuilder<PayoutPreview>(
        future: _preview,
        builder: (context, snap) {
          if (snap.hasError) {
            final e = snap.error;
            return Text(e is AppException ? e.message : '$e', style: const TextStyle(color: AppColors.error));
          }
          final p = snap.data;
          if (p == null) return const SizedBox(height: 60, child: Center(child: CircularProgressIndicator()));
          Widget row(String label, String value, {bool bold = false}) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(label, style: bold ? theme.textTheme.titleMedium : theme.textTheme.bodySmall),
                    Text(value, style: bold ? theme.textTheme.titleMedium : theme.textTheme.bodyMedium),
                  ],
                ),
              );
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Vai para sua chave Pix ${widget.wallet.pixKey}.', style: theme.textTheme.bodySmall),
              const SizedBox(height: 12),
              row('Valor', _cents(p.amountCents)),
              row(
                p.feeCents > 0 ? 'Taxa (${widget.wallet.withdrawalFeePercent}%)' : 'Taxa (saque grátis)',
                '- ${_cents(p.feeCents)}',
              ),
              const Divider(),
              row('Você recebe', _cents(p.netCents), bold: true),
              if (_error != null) ...[
                const SizedBox(height: 8),
                Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
              ],
            ],
          );
        },
      ),
      actions: [
        TextButton(onPressed: _sending ? null : () => Navigator.pop(context), child: const Text('Voltar')),
        FutureBuilder<PayoutPreview>(
          future: _preview,
          builder: (context, snap) => TextButton(
            onPressed: snap.hasData && !_sending ? _request : null,
            child: Text(_sending ? 'Enviando…' : 'Confirmar saque'),
          ),
        ),
      ],
    );
  }
}

class _Statement extends StatelessWidget {
  const _Statement({required this.wallet});

  final WalletSummary wallet;

  static const _payoutStatus = {
    'pending': ('Enviando', AppColors.warning),
    'sent': ('Enviado', AppColors.success),
    'failed': ('Falhou · valor devolvido', AppColors.error),
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (wallet.payouts.isNotEmpty) ...[
          const WHSectionHeader(title: 'Saques e repasses'),
          for (final p in wallet.payouts)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(p.kind == 'auto' ? 'Repasse de quarta' : 'Saque'),
              subtitle: Text([
                Formatters.dateTime(p.createdAt),
                if (p.feeCents > 0) 'taxa ${_cents(p.feeCents, p.currency)}',
                if (p.failureReason.isNotEmpty) p.failureReason,
                _payoutStatus[p.status]?.$1 ?? p.status,
              ].join(' · ')),
              trailing: Text(
                _cents(p.netCents, p.currency),
                style: theme.textTheme.titleMedium?.copyWith(color: _payoutStatus[p.status]?.$2),
              ),
            ),
          const SizedBox(height: 16),
        ],
        const WHSectionHeader(title: 'Extrato'),
        if (wallet.entries.isEmpty)
          const WHEmptyState(message: 'Seus ganhos aparecem aqui quando você concluir um serviço.')
        else
          for (final e in wallet.entries)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(e.kind == 'payout' && e.currency != baseCurrency ? 'Repasse' : walletEntryLabel[e.kind] ?? e.kind),
              subtitle: Text([
                if (e.note.isNotEmpty && e.note != walletEntryLabel[e.kind]) e.note,
                Formatters.dateTime(e.createdAt),
                if (e.availableAt.isAfter(now)) 'libera em ${Formatters.date(e.availableAt)}',
              ].join(' · ')),
              trailing: Text(
                '${e.amountCents > 0 ? '+ ' : '- '}${_cents(e.amountCents.abs(), e.currency)}',
                style: theme.textTheme.titleMedium?.copyWith(color: e.amountCents > 0 ? AppColors.success : null),
              ),
            ),
      ],
    );
  }
}

/// The goal closest to completion; opens the goals page.
class _GoalsCard extends ConsumerWidget {
  const _GoalsCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final goals = ref.watch(goalsProvider).value;
    final closest = goals == null ? null : closestGoal(goals.goals);
    return WHCard(
      onTap: () => context.push('/washer/goals'),
      child: Row(
        children: [
          const CircleAvatar(
            backgroundColor: AppColors.signal,
            foregroundColor: AppColors.ink,
            child: Icon(Icons.emoji_events_outlined),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Meta mais próxima', style: theme.textTheme.bodySmall),
                if (closest == null)
                  Text('Ver metas e bônus', style: theme.textTheme.titleSmall)
                else ...[
                  Text('${closest.goal.title} · nível ${closest.next.level}', style: theme.textTheme.titleSmall),
                  Text(
                    '${goalFraction(closest.goal.metric, closest.goal.progress, closest.next.target)} · bônus de ${_cents(closest.next.bonusCents)}',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}
