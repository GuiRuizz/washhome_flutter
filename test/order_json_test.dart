import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/core/domain/entities/order.dart';
import 'package:washhome_flutter/core/network/api_client.dart';
import 'package:washhome_flutter/core/storage/app_storage.dart';
import 'package:washhome_flutter/features/orders/data/api_order_repository.dart';

void main() {
  test('parses an order as the API sends it', () {
    final json = jsonDecode(File('test/fixtures/order.json').readAsStringSync());
    final order = Order.fromJson(json as Map<String, dynamic>);

    expect(order.status, OrderStatus.expired);
    expect(order.isOnDemand, isTrue);
    expect(order.respondBy, isNotNull);
    expect(order.items, hasLength(2));
    expect(order.title, 'Lavagem de 2 carros');
    expect(order.vehiclesLabel, 'Honda Civic, Jeep Compass');
    expect(order.items.first.serviceLabel, 'Lavagem Completa + Limpeza de motor');
    // Order add-ons keep the catalog id, so "repeat order" can preselect them.
    expect(order.addOns.single.id, 'add-motor');
  });

  test('list polling keeps the completion fields only the detail sends', () async {
    final detail = jsonDecode(File('test/fixtures/order.json').readAsStringSync()) as Map<String, dynamic>;
    detail['status'] = 'washing';
    final api = _FakeApi({
      '/orders/${detail['id']}': {...detail, 'completionAttemptsLeft': 4},
      '/orders': [detail],
    });
    final repo = ApiOrderRepository(api);

    await repo.getOrder(detail['id'] as String);
    expect((await repo.getOrders()).single.completionAttemptsLeft, 4);

    // Once the status moves on, the old values no longer apply.
    api.responses['/orders'] = [
      {...detail, 'status': 'completed'},
    ];
    expect((await repo.getOrders()).single.completionAttemptsLeft, isNull);
  });
}

class _FakeApi extends ApiClient {
  _FakeApi(this.responses) : super(AppStorage());

  final Map<String, Object> responses;

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? query, bool auth = true}) async => responses[path];
}
