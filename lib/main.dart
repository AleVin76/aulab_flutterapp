import 'package:flutter/material.dart';

import 'views/product_list.dart';
import 'views/widget_demo_page.dart';

void main() {
  runApp(const MyApp());
}

/// Root dell'app. È Stateful perché conserva il tema corrente (light/dark).
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const seed = Colors.blueAccent;

    return MaterialApp(
      title: 'Flutter APP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: seed)),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: _themeMode,
      //* rotta iniziale (sostituisce "home:", i due non vanno usati insieme)
      initialRoute: ProductList.routeName,
      //* mappa delle rotte: nome -> schermata
      routes: {
        ProductList.routeName: (context) => ProductList(
              isDark: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
            ),
        WidgetDemoPage.routeName: (context) => const WidgetDemoPage(),
      },
    );
  }
}
