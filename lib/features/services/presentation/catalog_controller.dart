import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/repositories/service_repository.dart';
import '../../../core/providers.dart';

final catalogControllerProvider =
    AsyncNotifierProvider<CatalogController, ServiceCatalog>(CatalogController.new);

class CatalogController extends AsyncNotifier<ServiceCatalog> {
  @override
  Future<ServiceCatalog> build() => ref.read(serviceRepositoryProvider).getCatalog();
}
