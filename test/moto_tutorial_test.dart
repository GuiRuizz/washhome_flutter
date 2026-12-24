import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/core/domain/entities/user.dart';
import 'package:washhome_flutter/core/domain/entities/wash_service.dart';
import 'package:washhome_flutter/features/home/presentation/widgets/main_shell.dart';
import 'package:washhome_flutter/features/tutorial/tutorial.dart';

void main() {
  test('moto hides car-only services and add-ons', () {
    final completa = WashService.fromJson({
      'id': 'srv-completa', 'name': 'Completa', 'description': '', 'durationMin': 70, 'basePrice': 70, 'carOnly': true,
    });
    expect(completa.carOnly, isTrue);
    expect(fitsVehicle(completa.carOnly, VehicleType.moto), isFalse);
    expect(fitsVehicle(completa.carOnly, VehicleType.sedan), isTrue);
    expect(fitsVehicle(false, VehicleType.moto), isTrue);
    expect(VehicleType.moto.multiplier, 0.6);
  });

  test('tutorialDone and tutorials parse from the API', () {
    expect(User.fromJson({'id': '1', 'name': 'A', 'email': 'a@b.c', 'phone': '1'}).tutorialDone, isFalse);
    expect(User.fromJson({'id': '1', 'name': 'A', 'email': 'a@b.c', 'phone': '1', 'tutorialDone': true}).tutorialDone, isTrue);
    final t = Tutorial({'id': 'detail', 'title': 'Detail', 'steps': ['a', 'b'], 'feature': 'detail'});
    expect(t.steps, ['a', 'b']);
    expect(t.feature, 'detail');
  });

  test('washer has a Tutoriais tab, the customer does not', () {
    expect(MainShell.tabsFor(washer: true).map((t) => t.label), contains('Tutoriais'));
    expect(MainShell.tabsFor(washer: false).map((t) => t.label), isNot(contains('Tutoriais')));
  });
}
