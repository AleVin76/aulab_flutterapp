/// Modello dati di un prodotto, costruito a partire dal JSON.
class Product {
  //* attributi della classe
  final String name;
  final double price;
  final bool inStore;
  final String urlImg;

  //* costruttore della classe
  const Product({
    required this.name,
    required this.price,
    required this.inStore,
    required this.urlImg,
  });

  //* Parsing Json -> oggetto Dart
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      name: json['name'] as String,
      // nel JSON il prezzo può arrivare come int (es. 10) o double (es. 9.99)
      price: (json['price'] as num).toDouble(),
      inStore: json['inStore'] as bool,
      urlImg: json['urlImg'] as String,
    );
  }

  /// Prezzo formattato all'italiana, es. "€ 1,99".
  String get formattedPrice =>
      '€ ${price.toStringAsFixed(2).replaceAll('.', ',')}';
}
