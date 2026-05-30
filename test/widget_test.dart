import 'package:flutter_test/flutter_test.dart';

import 'package:cotton_plant_guard/main.dart';

void main() {
  testWidgets('app loads start screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CottonPlantGuardApp());
    await tester.pumpAndSettle();

    expect(find.text('Cotton Plant Guard'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
