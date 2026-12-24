import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/errors/app_exception.dart';
import '../../../../core/providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_card.dart';

const _maxStagePhotos = 5;
const _maxPhotoBytes = 5 * 1024 * 1024;
const _beforeStatuses = {
  OrderStatus.requested,
  OrderStatus.accepted,
  OrderStatus.onTheWay,
  OrderStatus.arrived,
  OrderStatus.quoteRequested,
  OrderStatus.quoted,
};

/// Headers for protected photo URLs; re-read while no photo is on screen, so a
/// refreshed token is picked up.
final mediaHeadersProvider = FutureProvider.autoDispose<Map<String, String>>(
  (ref) => ref.read(apiClientProvider).authHeaders(),
);

/// Before photos (customer, until the wash starts) and after photos (Washer,
/// while washing or once done): evidence in case of a complaint. The API keeps
/// them forever and stamps the upload time itself.
class ServicePhotosCard extends StatelessWidget {
  const ServicePhotosCard({super.key, required this.order, this.washer = false});

  final Order order;
  final bool washer;

  @override
  Widget build(BuildContext context) {
    // A detail shop sends "before" photos when it picks the car up.
    final shopPickup = order.isDetail && (order.status == OrderStatus.pickingUp || order.status == OrderStatus.atShop);
    final stage = washer && !shopPickup ? 'after' : 'before';
    final open = washer
        ? shopPickup || order.status == order.finalStage || order.status == OrderStatus.completed
        : _beforeStatuses.contains(order.status);
    if (order.photos.isEmpty && !open) return const SizedBox.shrink();
    final theme = Theme.of(context);
    // Photos from before multi-car orders have no car: they belong to the first one.
    String? carOf(ServicePhoto p) => p.orderItemId ?? order.items.firstOrNull?.id;

    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.photo_camera_outlined, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text('Fotos do serviço', style: theme.textTheme.titleMedium),
            ],
          ),
          if (open) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.warning.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                washer
                    ? 'Opcional: sem fotos de depois, você não terá como provar o serviço feito se o cliente reclamar.'
                    : 'Opcional: sem fotos de antes, você não terá como provar o estado do carro se precisar reclamar.',
                style: theme.textTheme.bodySmall,
              ),
            ),
          ],
          for (final item in order.items)
            _CarPhotos(
              orderId: order.id,
              item: item,
              showTitle: order.items.length > 1,
              photos: order.photos.where((p) => carOf(p) == item.id).toList(),
              stage: stage,
              open: open,
            ),
          if (open) ...[
            const SizedBox(height: 12),
            Text(
              'Até $_maxStagePhotos fotos ${washer ? 'de depois' : 'de antes'} por carro (até 5 MB cada). '
              'Depois de enviadas, as fotos não podem ser trocadas nem apagadas.',
              style: theme.textTheme.labelSmall,
            ),
          ],
        ],
      ),
    );
  }
}

class _CarPhotos extends ConsumerStatefulWidget {
  const _CarPhotos({
    required this.orderId,
    required this.item,
    required this.showTitle,
    required this.photos,
    required this.stage,
    required this.open,
  });

  final String orderId;
  final OrderItem item;
  final bool showTitle;
  final List<ServicePhoto> photos;
  final String stage;
  final bool open;

  @override
  ConsumerState<_CarPhotos> createState() => _CarPhotosState();
}

class _CarPhotosState extends ConsumerState<_CarPhotos> {
  final _picked = <XFile>[];
  bool _sending = false;
  String? _error;

  int get _room => _maxStagePhotos - widget.photos.where((p) => p.stage == widget.stage).length;

  Future<void> _pick(ImageSource source) async {
    final picker = ImagePicker();
    final files = source == ImageSource.camera
        ? [?await picker.pickImage(source: source, imageQuality: 85)]
        : await picker.pickMultiImage(imageQuality: 85);
    if (files.isEmpty) return;
    final all = [..._picked, ...files];
    String? error;
    for (final f in files) {
      if (await f.length() > _maxPhotoBytes) error = '"${f.name}" tem mais de 5 MB.';
    }
    if (all.length > _room) error = 'Cabem mais $_room fotos.';
    setState(() {
      _error = error;
      if (error == null) _picked.addAll(files);
    });
  }

  Future<void> _send() async {
    setState(() {
      _sending = true;
      _error = null;
    });
    try {
      await ref.read(orderRepositoryProvider).addPhotos(widget.orderId, widget.item.id, _picked);
      _picked.clear();
    } on AppException catch (e) {
      _error = e.message;
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final canAdd = widget.open && _room > 0;
    if (widget.photos.isEmpty && !canAdd) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final vehicle = widget.item.vehicle;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (widget.showTitle)
            Text('${vehicle.displayName} · ${vehicle.plate}', style: theme.textTheme.titleMedium),
          for (final stage in const ['before', 'after'])
            if (widget.photos.where((p) => p.stage == stage).toList() case final list when list.isNotEmpty)
              _PhotoGroup(title: stage == 'before' ? 'Antes' : 'Depois', photos: list),
          if (canAdd) ...[
            if (_picked.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final (i, f) in _picked.indexed)
                    InputChip(
                      label: Text('Foto ${i + 1}'),
                      onDeleted: _sending ? null : () => setState(() => _picked.remove(f)),
                      deleteButtonTooltipMessage: 'Remover foto ${i + 1}',
                    ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton.icon(
                  onPressed: _sending ? null : () => _pick(ImageSource.camera),
                  icon: const Icon(Icons.photo_camera),
                  label: const Text('Tirar foto'),
                ),
                TextButton.icon(
                  onPressed: _sending ? null : () => _pick(ImageSource.gallery),
                  icon: const Icon(Icons.add_photo_alternate_outlined),
                  label: const Text('Galeria'),
                ),
              ],
            ),
            if (_error != null)
              Text(_error!, style: theme.textTheme.bodySmall?.copyWith(color: AppColors.error)),
            if (_picked.isNotEmpty)
              WHButton(
                label: 'Enviar ${_picked.length} ${_picked.length == 1 ? 'foto' : 'fotos'}',
                height: 48,
                loading: _sending,
                onPressed: _send,
              ),
          ],
        ],
      ),
    );
  }
}

class _PhotoGroup extends ConsumerWidget {
  const _PhotoGroup({required this.title, required this.photos});

  final String title;
  final List<ServicePhoto> photos;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final api = ref.read(apiClientProvider);
    final headers = ref.watch(mediaHeadersProvider).value;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title · enviadas em ${Formatters.dateTime(photos.last.createdAt)}',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          if (headers != null)
            SizedBox(
              height: 88,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: photos.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, i) => ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    api.mediaUrl(photos[i].url),
                    headers: headers,
                    width: 88,
                    height: 88,
                    fit: BoxFit.cover,
                    semanticLabel: '$title, foto ${i + 1}',
                    errorBuilder: (_, _, _) => const SizedBox(width: 88, child: Icon(Icons.broken_image)),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
