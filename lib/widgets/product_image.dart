import 'package:flutter/material.dart';

/// Immagine di rete con indicatore di caricamento e fallback in caso di errore.
class ProductImage extends StatelessWidget {
  final String url;
  final BoxFit fit;

  const ProductImage(this.url, {super.key, this.fit = BoxFit.cover});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      color: colors.surfaceContainerHighest,
      child: Image.network(
        url,
        fit: fit,
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : const Center(child: CircularProgressIndicator()),
        errorBuilder: (context, error, stack) => Center(
          child: Icon(Icons.image_not_supported, color: colors.outline),
        ),
      ),
    );
  }
}
