import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/domain/entities/order.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';
import '../washer_providers.dart';

const _codeLength = 6;
const _maxDisputePhotos = 6;
const _maxPhotoBytes = 5 * 1024 * 1024;

const _disputeStatusLabel = {
  'pending': 'Em análise',
  'approved': 'Aprovada',
  'rejected': 'Recusada',
  'closed': 'Encerrada',
};

/// Finishing the order: the customer's 6-character code or, if they won't
/// give it, photos for support to review.
class WasherCompletionCard extends ConsumerStatefulWidget {
  const WasherCompletionCard({super.key, required this.order});

  final Order order;

  @override
  ConsumerState<WasherCompletionCard> createState() => _WasherCompletionCardState();
}

class _WasherCompletionCardState extends ConsumerState<WasherCompletionCard> {
  final _code = TextEditingController();
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _code.dispose();
    super.dispose();
  }

  Future<void> _complete() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref.read(washerRepositoryProvider).complete(widget.order.id, _code.text);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Serviço concluído. O pagamento foi liberado.')),
        );
      }
      refreshWasher(ref, widget.order.id);
    } on AppException catch (e) {
      _error = e.message;
      _code.clear();
      ref.read(orderRepositoryProvider).getOrder(widget.order.id); // attempts left
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final theme = Theme.of(context);
    final dispute = order.completionDispute;
    final pending = dispute?.status == 'pending';
    final left = order.completionAttemptsLeft ?? 5;

    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Concluir serviço', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Peça ao cliente o código de 6 caracteres que aparece no app dele. '
            'Sem o código, o pagamento não é liberado.',
            style: theme.textTheme.bodySmall,
          ),
          if (dispute != null) ...[
            const SizedBox(height: 12),
            Text(
              'Análise do suporte: ${_disputeStatusLabel[dispute.status] ?? dispute.status} · '
              'enviada em ${Formatters.dateTime(dispute.createdAt)}',
              style: theme.textTheme.bodyMedium,
            ),
            if (dispute.reviewNote != null) Text('“${dispute.reviewNote}”', style: theme.textTheme.bodySmall),
          ],
          const SizedBox(height: 12),
          if (left <= 0)
            Text(
              pending
                  ? 'O código foi bloqueado depois de muitas tentativas. Aguarde a análise do suporte.'
                  : 'O código foi bloqueado depois de muitas tentativas. Envie fotos do serviço para o suporte analisar.',
              style: theme.textTheme.bodyMedium?.copyWith(color: AppColors.error),
            )
          else ...[
            TextField(
              controller: _code,
              maxLength: _codeLength,
              textAlign: TextAlign.center,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              style: theme.textTheme.headlineSmall?.copyWith(letterSpacing: 8, color: theme.colorScheme.onSurface),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]')),
                TextInputFormatter.withFunction((_, v) => v.copyWith(text: v.text.toUpperCase())),
              ],
              decoration: InputDecoration(
                labelText: 'Código de conclusão',
                hintText: 'A1B2C3',
                counterText: '',
                errorText: _error,
                helperText: '$left ${left == 1 ? 'tentativa restante' : 'tentativas restantes'}.',
              ),
              onChanged: (_) => setState(() => _error = null),
            ),
            const SizedBox(height: 12),
            WHButton(
              label: 'Concluir serviço',
              icon: const Icon(Icons.check, color: AppColors.white, size: 18),
              loading: _sending,
              onPressed: _code.text.length == _codeLength ? _complete : null,
            ),
          ],
          if (!pending)
            TextButton.icon(
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                builder: (_) => _DisputeSheet(orderId: order.id),
              ),
              icon: const Icon(Icons.support_agent),
              label: const Text('O cliente não quer passar o código'),
            ),
        ],
      ),
    );
  }
}

class _DisputeSheet extends ConsumerStatefulWidget {
  const _DisputeSheet({required this.orderId});

  final String orderId;

  @override
  ConsumerState<_DisputeSheet> createState() => _DisputeSheetState();
}

class _DisputeSheetState extends ConsumerState<_DisputeSheet> {
  final _reason = TextEditingController();
  final _photos = <XFile>[];
  bool _sending = false;
  String? _error;

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  Future<void> _pick(ImageSource source) async {
    final picker = ImagePicker();
    final files = source == ImageSource.camera
        ? [?await picker.pickImage(source: source, imageQuality: 85)]
        : await picker.pickMultiImage(imageQuality: 85);
    String? error;
    for (final f in files) {
      if (await f.length() > _maxPhotoBytes) error = '"${f.name}" tem mais de 5 MB.';
    }
    if (_photos.length + files.length > _maxDisputePhotos) error = 'Envie no máximo $_maxDisputePhotos fotos.';
    setState(() {
      _error = error;
      if (error == null) _photos.addAll(files);
    });
  }

  Future<void> _submit() async {
    final reason = _reason.text.trim();
    if (reason.length < 10) {
      return setState(() => _error = 'Descreva o que aconteceu (pelo menos 10 caracteres).');
    }
    if (_photos.isEmpty) return setState(() => _error = 'Adicione pelo menos uma foto do carro pronto.');
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref.read(washerRepositoryProvider).openDispute(widget.orderId, reason, _photos);
      refreshWasher(ref, widget.orderId);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fotos enviadas. O suporte vai analisar.')),
      );
    } on AppException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Solicitar análise do suporte', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Mostre que o serviço foi feito. O suporte confere as fotos e libera o pagamento se estiver tudo certo.',
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _reason,
            maxLength: 1000,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'O que aconteceu?',
              hintText: 'Ex.: terminei a lavagem às 15h e o cliente não quis passar o código.',
            ),
          ),
          Text('Fotos do carro pronto (${_photos.length}/$_maxDisputePhotos)', style: theme.textTheme.bodyMedium),
          Wrap(
            spacing: 8,
            children: [
              for (final (i, f) in _photos.indexed)
                InputChip(
                  label: Text('Foto ${i + 1}'),
                  onDeleted: () => setState(() => _photos.remove(f)),
                  deleteButtonTooltipMessage: 'Remover foto ${i + 1}',
                ),
            ],
          ),
          if (_photos.length < _maxDisputePhotos)
            Row(
              children: [
                TextButton.icon(
                  onPressed: () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Tirar foto'),
                ),
                TextButton.icon(
                  onPressed: () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.add_photo_alternate_outlined),
                  label: const Text('Galeria'),
                ),
              ],
            ),
          if (_error != null) Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
          const SizedBox(height: 12),
          WHButton(label: 'Enviar para análise', loading: _sending, onPressed: _submit),
        ],
      ),
    );
  }
}
