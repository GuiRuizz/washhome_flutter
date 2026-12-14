import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/features/store/domain/store_models.dart';

final _product = {
  'id': 'p1',
  'slug': 'vitrificador',
  'sku': 'AB-VT-001',
  'name': 'Vitrificador',
  'priceCents': 18990,
  'compareAtPriceCents': 22990,
  'stock': 25,
  'sponsored': true,
  'specs': [
    {'label': 'Dureza', 'value': '9H'},
  ],
  'images': <String>[],
  'seller': {'name': 'Detalhe Fino'},
};

void main() {
  test('product reads price, discount and seller', () {
    final p = Product.fromJson(_product);
    expect(p.discountPercent, 17);
    expect(p.specs.single.value, '9H');
    expect(p.sellerName, 'Detalhe Fino');
    expect(Product.fromJson({..._product, 'compareAtPriceCents': 0}).discountPercent, 0);
  });

  test('cart knows how many of a product it has', () {
    final cart = Cart.fromJson({
      'items': [
        {'product': _product, 'quantity': 2, 'totalCents': 37980},
      ],
      'itemCount': 2,
      'subtotalCents': 37980,
      'canCheckout': true,
    });
    expect(cart.quantityOf('p1'), 2);
    expect(cart.quantityOf('other'), 0);
  });

  test('checkout reads the order and the payment intent', () {
    final out = StorePayment.fromJson({
      'order': {
        'id': 'LJ-1',
        'status': 'pending_payment',
        'subtotalCents': 37980,
        'shippingCents': 0,
        'totalCents': 37980,
        'paymentMethod': 'pix',
        'shippingAddress': {'label': 'Casa', 'city': 'São Paulo'},
        'createdAt': '2026-12-14T10:00:00-03:00',
        'sellerOrders': [
          {
            'id': 's1',
            'status': 'pending',
            'items': [
              {'id': 'i1', 'productName': 'Vitrificador', 'unitPriceCents': 18990, 'quantity': 2, 'totalCents': 37980},
            ],
          },
        ],
        'itemCount': 2,
      },
      'clientSecret': 'pi_secret',
    });
    expect(out.order.unpaid, isTrue);
    expect(out.order.paymentMethod, PaymentMethod.pix);
    expect(out.order.sellerOrders.single.sellerName, 'Vendedor');
    expect(out.clientSecret, 'pi_secret');
    expect(out.publishableKey, '');
  });
}
