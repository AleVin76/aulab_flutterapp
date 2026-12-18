/// Modello dati di un prodotto.
class Product {
  final String name;
  final double price;
  final String imageUrl;

  const Product({
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  /// Prezzo formattato all'italiana, es. "€ 1,99".
  String get formattedPrice =>
      '€ ${price.toStringAsFixed(2).replaceAll('.', ',')}';
}
