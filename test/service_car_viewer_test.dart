import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/core/domain/entities/enums.dart';
import 'package:washhome_flutter/features/services/presentation/widgets/service_car_viewer.dart';

void main() {
  // There is no WebView in tests: Android covers "it failed", Windows "not supported".
  testWidgets(
    'the 3D car takes no space when it cannot be shown',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Column(
            children: [
              ServiceCarViewer(serviceId: 'srv-simples', vehicleType: VehicleType.sedan, vehicleColor: 'Prata'),
              Text('Serviços'),
            ],
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(ServiceCarViewer)).height, 0);
      expect(find.text('Serviços'), findsOneWidget);
    },
    variant: const TargetPlatformVariant({TargetPlatform.android, TargetPlatform.windows}),
  );
}
