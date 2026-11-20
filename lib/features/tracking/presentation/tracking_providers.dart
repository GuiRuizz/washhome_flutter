import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/domain/entities/order.dart';
import '../../../core/providers.dart';

/// Posição simulada do lavador, atualizada pelo mock a cada 3 segundos.
final washerPositionProvider = StreamProvider.family<Washer?, String>((ref, orderId) {
  return ref.read(trackingRepositoryProvider).watchWasherPosition(orderId);
});
