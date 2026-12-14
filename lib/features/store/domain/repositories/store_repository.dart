import '../../../../core/domain/entities/enums.dart';
import '../store_models.dart';

abstract interface class StoreRepository {
  Future<List<Category>> categories();
  Future<List<Product>> products(ProductFilters filters);
  /// Brands of the products matching [filters], for the brand chips.
  Future<List<String>> brands(ProductFilters filters);
  Future<({Product product, List<Product> related})> product(String slug);

  Future<Cart> cart();
  /// Quantity 0 removes the product.
  Future<Cart> setCartItem(String productId, int quantity);
  Future<Cart> clearCart();

  /// [idempotencyKey]: same key for retries of one checkout.
  Future<StorePayment> checkout({
    required String addressId,
    required PaymentMethod method,
    required String idempotencyKey,
  });
  Future<List<StoreOrder>> orders();
  Future<StoreOrder> order(String id);
  Future<StorePayment> pay(String orderId, PaymentMethod method);
  Future<StoreOrder> cancel(String orderId);
}
