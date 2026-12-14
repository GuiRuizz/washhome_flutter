// Store (marketplace) as the API sends it. Money is in cents here, unlike the
// service orders.
import '../../../core/domain/entities/enums.dart';
import '../../../core/utils/formatters.dart';

typedef Json = Map<String, dynamic>;

int _int(Object? v) => (v as num?)?.toInt() ?? 0;
DateTime? _date(Object? v) => v == null ? null : DateTime.parse(v as String);
List<Json> _list(Object? v) => [for (final e in v as List? ?? const []) (e as Map).cast<String, dynamic>()];

String money(int cents) => Formatters.currency(cents / 100);

class Category {
  Category.fromJson(Json j)
      : id = j['id'] as String,
        name = j['name'] as String,
        slug = j['slug'] as String,
        children = [for (final c in _list(j['children'])) Category.fromJson(c)];

  final String id;
  final String name;
  final String slug;
  final List<Category> children;
}

class Product {
  Product.fromJson(Json j)
      : id = j['id'] as String,
        slug = j['slug'] as String,
        sku = j['sku'] as String? ?? '',
        name = j['name'] as String,
        summary = j['summary'] as String? ?? '',
        description = j['description'] as String? ?? '',
        brand = j['brand'] as String? ?? '',
        priceCents = _int(j['priceCents']),
        compareAtPriceCents = _int(j['compareAtPriceCents']),
        stock = _int(j['stock']),
        sponsored = j['sponsored'] == true,
        specs = [for (final s in _list(j['specs'])) (label: s['label'] as String, value: s['value'] as String)],
        images = [for (final i in j['images'] as List? ?? const []) i as String],
        categoryName = (j['category'] as Map?)?['name'] as String?,
        sellerName = (j['seller'] as Map?)?['name'] as String?;

  final String id;
  final String slug;
  final String sku;
  final String name;
  final String summary;
  final String description;
  final String brand;
  final int priceCents;
  final int compareAtPriceCents;
  final int stock;
  final bool sponsored;
  final List<({String label, String value})> specs;
  /// API paths; the first one is the cover.
  final List<String> images;
  final String? categoryName;
  final String? sellerName;

  int get discountPercent =>
      compareAtPriceCents > priceCents ? ((1 - priceCents / compareAtPriceCents) * 100).round() : 0;
}

class CartLine {
  CartLine.fromJson(Json j)
      : product = Product.fromJson((j['product'] as Map).cast()),
        quantity = _int(j['quantity']),
        problem = j['problem'] as String?,
        totalCents = _int(j['totalCents']);

  final Product product;
  final int quantity;
  /// Why the line can't be bought as is (stock, unpublished).
  final String? problem;
  final int totalCents;
}

class Cart {
  Cart.fromJson(Json j)
      : items = [for (final l in _list(j['items'])) CartLine.fromJson(l)],
        itemCount = _int(j['itemCount']),
        subtotalCents = _int(j['subtotalCents']),
        canCheckout = j['canCheckout'] == true;

  final List<CartLine> items;
  final int itemCount;
  final int subtotalCents;
  final bool canCheckout;

  int quantityOf(String productId) =>
      items.where((l) => l.product.id == productId).firstOrNull?.quantity ?? 0;
}

const storeOrderStatusLabel = {
  'pending_payment': 'Aguardando pagamento',
  'paid': 'Pago',
  'completed': 'Entregue',
  'cancelled': 'Cancelado',
};

const fulfillmentFlow = ['pending', 'processing', 'shipped', 'delivered'];

const fulfillmentLabel = {
  'pending': 'Aguardando separação',
  'processing': 'Em separação',
  'shipped': 'Enviado',
  'delivered': 'Entregue',
  'cancelled': 'Cancelado',
};

class StoreOrderItem {
  StoreOrderItem.fromJson(Json j)
      : id = j['id'] as String,
        productName = j['productName'] as String,
        sku = j['sku'] as String? ?? '',
        image = j['image'] as String?,
        unitPriceCents = _int(j['unitPriceCents']),
        quantity = _int(j['quantity']),
        totalCents = _int(j['totalCents']);

  final String id;
  final String productName;
  final String sku;
  final String? image;
  final int unitPriceCents;
  final int quantity;
  final int totalCents;
}

/// One seller's part of an order: its items and delivery.
class SellerOrder {
  SellerOrder.fromJson(Json j)
      : id = j['id'] as String,
        sellerName = (j['seller'] as Map?)?['name'] as String? ?? 'Vendedor',
        status = j['status'] as String,
        trackingCode = j['trackingCode'] as String? ?? '',
        shippedAt = _date(j['shippedAt']),
        items = [for (final i in _list(j['items'])) StoreOrderItem.fromJson(i)];

  final String id;
  final String sellerName;
  final String status;
  final String trackingCode;
  final DateTime? shippedAt;
  final List<StoreOrderItem> items;
}

class StoreOrder {
  StoreOrder.fromJson(Json j)
      : id = j['id'] as String,
        status = j['status'] as String,
        subtotalCents = _int(j['subtotalCents']),
        shippingCents = _int(j['shippingCents']),
        totalCents = _int(j['totalCents']),
        paymentMethod = j['paymentMethod'] == 'pix' ? PaymentMethod.pix : PaymentMethod.creditCard,
        paidAt = _date(j['paidAt']),
        shippingAddress = (j['shippingAddress'] as Map?)?.cast<String, dynamic>() ?? const {},
        createdAt = DateTime.parse(j['createdAt'] as String),
        sellerOrders = [for (final s in _list(j['sellerOrders'])) SellerOrder.fromJson(s)],
        itemCount = _int(j['itemCount']);

  final String id;
  final String status;
  final int subtotalCents;
  final int shippingCents;
  final int totalCents;
  final PaymentMethod paymentMethod;
  final DateTime? paidAt;
  /// label, street, number, complement, district, city, state, zip.
  final Json shippingAddress;
  final DateTime createdAt;
  final List<SellerOrder> sellerOrders;
  final int itemCount;

  bool get unpaid => status == 'pending_payment';
}

/// Checkout and pay: the order plus the Stripe PaymentIntent, when enabled.
class StorePayment {
  StorePayment.fromJson(Json j)
      : order = StoreOrder.fromJson((j['order'] as Map).cast()),
        clientSecret = j['clientSecret'] as String? ?? '',
        publishableKey = j['publishableKey'] as String? ?? '';

  final StoreOrder order;
  final String clientSecret;
  final String publishableKey;
}

const storeSorts = {
  'relevance': 'Relevância',
  'best_selling': 'Mais vendidos',
  'newest': 'Mais recentes',
  'price_asc': 'Menor preço',
  'price_desc': 'Maior preço',
};

/// Catalog filters; a record so providers can key on it.
typedef ProductFilters = ({String q, String category, String brand, bool inStock, String sort});

const noFilters = (q: '', category: '', brand: '', inStock: false, sort: 'relevance');
