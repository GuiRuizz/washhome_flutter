import '../../../core/domain/entities/enums.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/store_repository.dart';
import '../domain/store_models.dart';

class ApiStoreRepository implements StoreRepository {
  ApiStoreRepository(this._api);

  final ApiClient _api;

  Json _map(dynamic data) => (data as Map).cast<String, dynamic>();

  Map<String, dynamic> _query(ProductFilters f) => {
        if (f.q.trim().isNotEmpty) 'q': f.q.trim(),
        if (f.category.isNotEmpty) 'category': f.category,
        if (f.brand.isNotEmpty) 'brand': f.brand,
        if (f.inStock) 'inStock': 'true',
        if (f.sort != 'relevance') 'sort': f.sort,
      };

  @override
  Future<List<Category>> categories() async =>
      [for (final c in await _api.get('/store/categories', auth: false) as List) Category.fromJson(_map(c))];

  @override
  // shortcut: one page of 100, no infinite scroll; page through meta.totalPages when the catalog grows.
  Future<List<Product>> products(ProductFilters filters) async => [
        for (final p in await _api.get('/store/products', query: {..._query(filters), 'pageSize': 100}, auth: false)
            as List)
          Product.fromJson(_map(p)),
      ];

  @override
  Future<List<String>> brands(ProductFilters filters) async {
    final data = _map(await _api.get('/store/products/facets', query: _query((
      q: filters.q,
      category: filters.category,
      brand: '',
      inStock: filters.inStock,
      sort: 'relevance',
    )), auth: false));
    return [for (final b in data['brands'] as List? ?? const []) (b as Map)['brand'] as String];
  }

  @override
  Future<({Product product, List<Product> related})> product(String slug) async {
    final data = _map(await _api.get('/store/products/${Uri.encodeComponent(slug)}', auth: false));
    return (
      product: Product.fromJson(_map(data['product'])),
      related: [for (final p in data['related'] as List? ?? const []) Product.fromJson(_map(p))],
    );
  }

  @override
  Future<Cart> cart() async => Cart.fromJson(_map(await _api.get('/store/cart')));

  @override
  Future<Cart> setCartItem(String productId, int quantity) async =>
      Cart.fromJson(_map(await _api.put('/store/cart/items/$productId', body: {'quantity': quantity})));

  @override
  Future<Cart> clearCart() async => Cart.fromJson(_map(await _api.delete('/store/cart')));

  @override
  Future<StorePayment> checkout({
    required String addressId,
    required PaymentMethod method,
    required String idempotencyKey,
  }) async =>
      StorePayment.fromJson(_map(await _api.post(
        '/store/checkout',
        body: {'addressId': addressId, 'paymentMethod': method.value},
        auth: true,
        headers: {'Idempotency-Key': idempotencyKey},
      )));

  @override
  Future<List<StoreOrder>> orders() async => [
        for (final o in await _api.get('/store/orders', query: {'pageSize': 50}) as List) StoreOrder.fromJson(_map(o)),
      ];

  @override
  Future<StoreOrder> order(String id) async => StoreOrder.fromJson(_map(await _api.get('/store/orders/$id')));

  @override
  Future<StorePayment> pay(String orderId, PaymentMethod method) async => StorePayment.fromJson(
        _map(await _api.post('/store/orders/$orderId/pay', body: {'paymentMethod': method.value}, auth: true)),
      );

  @override
  Future<StoreOrder> cancel(String orderId) async =>
      StoreOrder.fromJson(_map(await _api.post('/store/orders/$orderId/cancel', auth: true)));
}
