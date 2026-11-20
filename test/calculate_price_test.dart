import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/core/domain/entities/vehicle.dart';
import 'package:washhome_flutter/core/domain/entities/wash_service.dart';
import 'package:washhome_flutter/features/services/domain/usecases/calculate_price.dart';

void main() {
  const calculate = CalculatePrice();
  const service = WashService(
    id: 'srv',
    name: 'Lavagem Completa',
    description: 'Externa + interna',
    durationMin: 70,
    basePrice: 70,
  );
  const hatch = Vehicle(
    id: 'v1',
    brand: 'Honda',
    model: 'Fit',
    color: 'Prata',
    plate: 'ABC-1234',
    type: VehicleType.hatch,
  );
  const suv = Vehicle(
    id: 'v2',
    brand: 'Toyota',
    model: 'Corolla Cross',
    color: 'Preto',
    plate: 'ABC1D23',
    type: VehicleType.suv,
  );
  const addOn = AddOn(id: 'a1', name: 'Limpeza de motor', price: 40);

  test('aplica multiplicador do tipo de veículo', () {
    final result = calculate.call(service: service, vehicleType: VehicleType.suv);
    expect(result.multiplier, 1.3);
    expect(result.servicePrice, 91.0);
  });

  test('soma adicionais e aplica desconto', () {
    final result = calculate.forVehicle(
      service: service,
      vehicle: hatch,
      addOns: const [addOn],
      discountRate: 0.1,
    );
    expect(result.subtotal, 110.0);
    expect(result.discount, 11.0);
    expect(result.total, 99.0);
  });

  test('multipliers personalizados substituem o padrão', () {
    final result = calculate.forVehicle(
      service: service,
      vehicle: suv,
      multipliers: const {'suv': 1.0},
    );
    expect(result.total, 70.0);
  });
}
