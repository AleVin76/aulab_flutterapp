import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:aulab_flutterapp/main.dart';
import 'package:aulab_flutterapp/models/product.dart';
import 'package:aulab_flutterapp/views/widget_demo_page.dart';

/// Lascia completare il caricamento reale (asincrono) del JSON dagli assets.
Future<void> loadData(WidgetTester tester) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await tester.pump();
}

/// Le immagini di rete restano in caricamento (spinner infinito) nei test,
/// quindi pumpAndSettle non termina: avanziamo il tempo delle animazioni.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  test('Product.fromJson converte la mappa in oggetto', () {
    final p = Product.fromJson({
      'name': 'Mouse',
      'price': 30, // int: deve diventare double
      'inStore': true,
      'urlImg': 'https://example.com/m.png',
    });
    expect(p.name, 'Mouse');
    expect(p.price, 30.0);
    expect(p.inStore, isTrue);
    expect(p.formattedPrice, '€ 30,00');
  });

  testWidgets('Carica il JSON e naviga al dettaglio e ritorno', (
    WidgetTester tester,
  ) async {
    // schermo verticale tipo smartphone, così il dettaglio sta tutto a video
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await loadData(tester); // attende il FutureBuilder

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Laptop'), findsOneWidget);
    expect(find.text('€ 999,99'), findsOneWidget);

    // Navigator.push -> dettaglio
    await tester.tap(find.text('Laptop'));
    await settle(tester);
    expect(find.text('Disponibile in negozio'), findsOneWidget);

    // Navigator.pop -> lista
    await tester.tap(find.text('Torna alla lista'));
    await settle(tester);
    expect(find.byType(GridView), findsOneWidget);

    // Vista a lista
    await tester.tap(find.text('Lista'));
    await settle(tester);
    expect(find.byType(ListTile), findsWidgets);
  });

  testWidgets('Named route dal drawer e cambio tema', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await loadData(tester);

    // Light -> Dark
    BuildContext ctx = tester.element(find.byType(Scaffold).first);
    expect(Theme.of(ctx).brightness, Brightness.light);
    await tester.tap(find.byIcon(Icons.dark_mode));
    await settle(tester);
    ctx = tester.element(find.byType(Scaffold).first);
    expect(Theme.of(ctx).brightness, Brightness.dark);

    // Drawer -> pushNamed('/widgets')
    await tester.tap(find.byTooltip('Open navigation menu'));
    await settle(tester);
    await tester.tap(find.text('Demo widget'));
    await settle(tester);
    expect(find.byType(WidgetDemoPage), findsOneWidget);
  });
}
