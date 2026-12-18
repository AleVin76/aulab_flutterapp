import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aulab_flutterapp/main.dart';

void main() {
  testWidgets('Mostra la griglia, passa alla lista e cambia tema',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // All'avvio: vista a griglia
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Mela'), findsOneWidget);
    expect(find.text('€ 1,99'), findsOneWidget);

    // Passa alla vista a lista
    await tester.tap(find.text('Lista'));
    await tester.pumpAndSettle();
    expect(find.byType(GridView), findsNothing);
    expect(find.byType(ListTile), findsWidgets);

    // Light -> Dark mode
    BuildContext ctx = tester.element(find.byType(Scaffold).first);
    expect(Theme.of(ctx).brightness, Brightness.light);
    await tester.tap(find.byIcon(Icons.dark_mode));
    await tester.pumpAndSettle();
    ctx = tester.element(find.byType(Scaffold).first);
    expect(Theme.of(ctx).brightness, Brightness.dark);
  });
}
