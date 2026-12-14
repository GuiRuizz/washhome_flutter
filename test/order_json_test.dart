import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/core/domain/entities/order.dart';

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
}
