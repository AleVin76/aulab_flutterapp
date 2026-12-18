import 'package:flutter/material.dart';

import 'pages/products_page.dart';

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
      // Tema chiaro
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
      ),
      // Tema scuro
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      // Quale dei due temi usare (light, dark o system)
      themeMode: _themeMode,
      home: ProductsPage(
        isDark: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
