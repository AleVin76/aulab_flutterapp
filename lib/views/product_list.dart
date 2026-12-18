import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'product_detail.dart';
import 'widget_demo_page.dart';

/// Schermata principale: carica i prodotti dal JSON con un FutureBuilder
/// e li mostra a griglia o a lista.
class ProductList extends StatefulWidget {
  //* nome della rotta (usato in main.dart e con Navigator.pushNamed)
  static const routeName = '/';

  final bool isDark;
  final VoidCallback onToggleTheme;

  const ProductList({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  // il Future viene creato UNA volta in initState: se lo creassimo nel
  // build, il file verrebbe riletto a ogni rebuild (es. cambio tema)
  late Future<List<Product>> futureProducts;
  int _selectedIndex = 0; // 0 = griglia, 1 = lista

  @override
  void initState() {
    super.initState();
    futureProducts = loadProducts();
  }

  //* Navigazione con Navigator.push + MaterialPageRoute:
  //* il prodotto viene passato alla nuova schermata tramite il costruttore
  void _openDetail(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ProductDetail(product: product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prodotti'),
        actions: [
          IconButton(
            tooltip: widget.isDark ? 'Modalità chiara' : 'Modalità scura',
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),
      drawer: _buildDrawer(context),
      body: SafeArea(
        child: FutureBuilder<List<Product>>(
          future: futureProducts,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return const Center(child: Text('Errore nel caricamento dei dati'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('Nessun prodotto disponibile'));
            }
            final products = snapshot.data!;
            return _selectedIndex == 0
                ? _buildGrid(products)
                : _buildList(products);
          },
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Griglia'),
          NavigationDestination(icon: Icon(Icons.view_list), label: 'Lista'),
        ],
      ),
    );
  }

  /// Griglia responsive: numero di colonne in base alla larghezza.
  Widget _buildGrid(List<Product> products) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1100
            ? 5
            : width >= 800
                ? 4
                : width >= 550
                    ? 3
                    : 2;
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) => ProductCard(
            product: products[index],
            onTap: () => _openDetail(products[index]),
          ),
        );
      },
    );
  }

  Widget _buildList(List<Product> products) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductTile(
        product: products[index],
        onTap: () => _openDetail(products[index]),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                'AuLab Flutter',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.store),
            title: const Text('Prodotti'),
            selected: true,
            onTap: () => Navigator.pop(context), // chiude il drawer
          ),
          ListTile(
            leading: const Icon(Icons.widgets),
            title: const Text('Demo widget'),
            onTap: () {
              Navigator.pop(context); // chiude il drawer
              //* Navigazione con named route
              Navigator.pushNamed(context, WidgetDemoPage.routeName);
            },
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Dark mode'),
            value: widget.isDark,
            onChanged: (_) => widget.onToggleTheme(),
          ),
        ],
      ),
    );
  }
}
