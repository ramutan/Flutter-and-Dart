import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prince_ram_calculator/main.dart';

void main() {
  testWidgets('shows Prince Ram branding and calculates expressions', (
    tester,
  ) async {
    _useCalculatorViewport(tester);
    await tester.pumpWidget(const PrinceRamCalculatorApp());
    await tester.pumpAndSettle();

    expect(find.text('Prince Ram'), findsOneWidget);

    for (final key in ['1', '+', '2', '=']) {
      await tester.tap(find.text(key));
      await tester.pump();
    }

    expect(_displayedValue(tester), '3');
  });

  testWidgets('shows an error when dividing by zero', (tester) async {
    _useCalculatorViewport(tester);
    await tester.pumpWidget(const PrinceRamCalculatorApp());
    await tester.pumpAndSettle();

    for (final key in ['8', '÷', '0', '=']) {
      await tester.tap(find.text(key));
      await tester.pump();
    }

    expect(_displayedValue(tester), 'Error');

    await tester.tap(find.text('AC'));
    await tester.pump();

    expect(_displayedValue(tester), '0');
  });
}

String _displayedValue(WidgetTester tester) {
  final display = tester.widget<FittedBox>(
    find.byKey(const Key('calculator-display')),
  );
  return (display.child! as Text).data!;
}

void _useCalculatorViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(430, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
