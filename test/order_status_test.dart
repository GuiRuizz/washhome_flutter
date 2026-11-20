import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';

void main() {
  test('progressão de status segue a ordem esperada', () {
    expect(
      OrderStatus.progression,
      [
        OrderStatus.requested,
        OrderStatus.accepted,
        OrderStatus.onTheWay,
        OrderStatus.arrived,
        OrderStatus.washing,
        OrderStatus.completed,
      ],
    );
    expect(OrderStatus.requested.next, OrderStatus.accepted);
    expect(OrderStatus.washing.next, OrderStatus.completed);
    expect(OrderStatus.completed.next, isNull);
  });

  test('statuses ativos e finais', () {
    expect(OrderStatus.onTheWay.isActive, isTrue);
    expect(OrderStatus.completed.isActive, isFalse);
    expect(OrderStatus.completed.isFinished, isTrue);
    expect(OrderStatus.cancelled.isFinished, isTrue);
  });
}
