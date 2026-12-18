import 'package:flutter/material.dart';

import '../models/product.dart';
import '../widgets/product_image.dart';
import 'product_list.dart';

/// Schermata di dettaglio: riceve il prodotto dal costruttore.
class ProductDetail extends StatelessWidget {
  final Product product;

  const ProductDetail({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      // la freccia "indietro" nell'AppBar viene aggiunta in automatico
      // perché la schermata è stata aperta con Navigator.push
      appBar: AppBar(title: Text(product.name)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: ProductImage(product.urlImg),
                  ),
                ),
                const SizedBox(height: 20),
                Text(product.name, style: theme.textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(
                  product.formattedPrice,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      product.inStore ? Icons.check_circle : Icons.cancel,
                      color: product.inStore ? Colors.green : Colors.red,
                    ),
                    const SizedBox(width: 8),
                    Text(product.inStore ? 'Disponibile in negozio' : 'Non disponibile'),
                  ],
                ),
                const SizedBox(height: 32),
                //* Navigator.pop: torna alla schermata precedente
                FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Torna alla lista'),
                ),
                const SizedBox(height: 8),
                //* Named route: torna alla home togliendo tutte le schermate
                //* dallo stack (pushNamed('/') ne aggiungerebbe una nuova)
                OutlinedButton.icon(
                  onPressed: () => Navigator.popUntil(
                    context,
                    ModalRoute.withName(ProductList.routeName),
                  ),
                  icon: const Icon(Icons.home),
                  label: const Text('Vai alla Home'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
