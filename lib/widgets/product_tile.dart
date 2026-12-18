import 'package:flutter/material.dart';

import '../models/product.dart';
import 'product_image.dart';

/// Riga prodotto usata nella vista a lista (ListView).
class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;

  const ProductTile({super.key, required this.product, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: SizedBox(
            width: 64,
            height: 64,
            child: ProductImage(product.urlImg),
          ),
        ),
        title: Text(product.name, style: theme.textTheme.titleMedium),
        subtitle: Text(product.inStore ? 'Disponibile' : 'Esaurito'),
        trailing: Text(
          product.formattedPrice,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
