import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../domain/store_models.dart';

final storeCategoriesProvider = FutureProvider<List<Category>>(
  (ref) => ref.read(storeRepositoryProvider).categories(),
);

final storeProductsProvider = FutureProvider.autoDispose.family<List<Product>, ProductFilters>(
  (ref, filters) => ref.read(storeRepositoryProvider).products(filters),
);

final storeBrandsProvider = FutureProvider.autoDispose.family<List<String>, ProductFilters>(
  (ref, filters) => ref.read(storeRepositoryProvider).brands(filters),
);

final storeProductProvider = FutureProvider.autoDispose.family(
  (ref, String slug) => ref.read(storeRepositoryProvider).product(slug),
);

final storeOrdersProvider = FutureProvider.autoDispose<List<StoreOrder>>(
  (ref) => ref.read(storeRepositoryProvider).orders(),
);

final storeOrderProvider = FutureProvider.autoDispose.family<StoreOrder, String>(
  (ref, id) => ref.read(storeRepositoryProvider).order(id),
);

// autoDispose: the cart belongs to the signed-in user, not the app.
final cartProvider = AsyncNotifierProvider.autoDispose<CartController, Cart>(CartController.new);

/// The server's cart; every change returns the new cart.
class CartController extends AsyncNotifier<Cart> {
  @override
  Future<Cart> build() => ref.read(storeRepositoryProvider).cart();

  /// Throws AppException (stock, unpublished) and keeps the current cart.
  Future<void> setItem(String productId, int quantity) async {
    state = AsyncData(await ref.read(storeRepositoryProvider).setCartItem(productId, quantity));
  }

  Future<void> clear() async {
    state = AsyncData(await ref.read(storeRepositoryProvider).clearCart());
  }
}
