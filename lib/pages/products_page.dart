import 'package:flutter/material.dart';

import '../data/products.dart';
import '../widgets/product_card.dart';
import '../widgets/product_tile.dart';
import 'widget_demo_page.dart';

/// Pagina principale: scaffolding completo (AppBar, Drawer, body,
/// NavigationBar) con la lista prodotti mostrata a griglia o a lista.
class ProductsPage extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const ProductsPage({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
  });

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  int _selectedIndex = 0; // 0 = griglia, 1 = lista

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- AppBar: titolo + pulsante Light/Dark mode ---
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

      // --- Drawer: menu laterale ---
      drawer: Drawer(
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
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.widgets),
              title: const Text('Demo widget'),
              onTap: () {
                Navigator.pop(context); // chiude il drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WidgetDemoPage()),
                );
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
      ),

      // --- Body: griglia o lista in base alla tab selezionata ---
      body: SafeArea(
        child: _selectedIndex == 0 ? const _ProductsGrid() : const _ProductsList(),
      ),

      // --- NavigationBar: cambia la vista ---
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
}

/// Vista a griglia: numero di colonne calcolato con LayoutBuilder (responsive).
class _ProductsGrid extends StatelessWidget {
  const _ProductsGrid();

  @override
  Widget build(BuildContext context) {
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
            childAspectRatio: 0.75, // card più alte che larghe
          ),
          itemBuilder: (context, index) =>
              ProductCard(product: products[index]),
        );
      },
    );
  }
}

/// Vista a lista: ListView.builder crea solo le righe visibili.
class _ProductsList extends StatelessWidget {
  const _ProductsList();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductTile(product: products[index]),
    );
  }
}
