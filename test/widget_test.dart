import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:number_generator/app.dart';
import 'package:number_generator/widgets/my_button_widget.dart';

void main() {
  testWidgets('tapping a tick pick generates a new number', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final container = find.byType(MyButton).first;
    final seen = <String>{};

    for (var i = 0; i < 10; i++) {
      seen.add(
        tester.widget<Text>(find.descendant(of: container, matching: find.byType(Text))).data!,
      );
      await tester.tap(find.byIcon(Icons.check).first);
      // wait out the 600ms feedback flash before the next round
      await tester.pump(const Duration(milliseconds: 700));
    }

    expect(seen.length, greaterThan(1));
  });
}
