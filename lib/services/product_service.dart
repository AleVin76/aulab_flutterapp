import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Carica la lista prodotti dal file JSON negli assets.
Future<List<Product>> loadProducts() async {
  // caricamento del file json dagli assets (registrato in pubspec.yaml)
  final String jsonString =
      await rootBundle.loadString('assets/data/products.json');
  // decodifica il json in una lista di mappe
  final List<dynamic> jsonList = jsonDecode(jsonString);
  // converte ogni mappa Json in un oggetto Dart Product
  return jsonList
      .map((item) => Product.fromJson(item as Map<String, dynamic>))
      .toList();
}
