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
    expect(OrderStatus.washing.progressIndexIn('scheduled'), 4);
  });

  test('detail: orçamento, busca, loja e devolução', () {
    expect(OrderStatus.progressionFor('detail'), [
      OrderStatus.quoteRequested,
      OrderStatus.quoted,
      OrderStatus.accepted,
      OrderStatus.pickingUp,
      OrderStatus.atShop,
      OrderStatus.delivering,
      OrderStatus.completed,
    ]);
    expect(OrderStatus.atShop.progressIndexIn('detail'), 4);
    expect(OrderStatus.quoted.isActive, isTrue);
  });

  test('statuses ativos e finais', () {
    expect(OrderStatus.onTheWay.isActive, isTrue);
    expect(OrderStatus.completed.isActive, isFalse);
    expect(OrderStatus.completed.isFinished, isTrue);
    expect(OrderStatus.cancelled.isFinished, isTrue);
  });
}
