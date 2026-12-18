import 'package:flutter/material.dart';

import '../models/product.dart';
import 'product_image.dart';

/// Card prodotto usata nella vista a griglia (GridView).
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      clipBehavior: Clip.antiAlias, // ritaglia l'immagine sugli angoli arrotondati
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // L'immagine occupa tutto lo spazio rimanente della card
          Expanded(child: ProductImage(product.imageUrl)),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  product.formattedPrice,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
