import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/features/vehicles/presentation/widgets/vehicle_color_field.dart';

void main() {
  test('hex helpers round trip and map old names', () {
    expect(hexFromColor(colorFromHex('#0abab5')), '#0abab5');
    expect(hexForName(' prata '), '#b4bcc4');
    expect(hexForName('azul tiffany'), '#7d858d');
  });

  testWidgets('Nova cor names a colour from the palette', (tester) async {
    VehicleColor? picked;
    // tall screen: the whole menu is built, "Nova cor" included
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(body: VehicleColorField(value: null, onChanged: (c) => picked = c)),
    ));
    await tester.tap(find.text('Selecione a cor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Nova cor').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Azul Tiffany');
    await tester.tap(find.text('Usar cor'));
    await tester.pumpAndSettle();
    expect(picked?.name, 'Azul Tiffany');
    expect(picked?.hex, '#1d5fa6');
  });
}
