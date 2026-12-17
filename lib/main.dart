import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter APP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.blueAccent)),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Flutter'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              SectionTitle('1. Widget base'),
              WidgetBaseDemo(),
              SectionTitle('2. Container, Row e Column'),
              ContainerRowColumnDemo(),
              SectionTitle('3. IconButton'),
              IconButtonDemo(),
              SectionTitle('4. Layout Responsive e Adaptive'),
              ResponsiveAdaptiveDemo(),
              SectionTitle('5. MediaQuery e LayoutBuilder'),
              MediaQueryLayoutBuilderDemo(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Titolo di sezione riutilizzabile.
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 1. WIDGET BASE
// Text, Icon, Image, ElevatedButton, Divider, SizedBox
// ---------------------------------------------------------------------------
class WidgetBaseDemo extends StatelessWidget {
  const WidgetBaseDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Text: mostra una stringa con uno stile
        const Text(
          'Questo è un widget Text',
          style: TextStyle(fontSize: 18, fontStyle: FontStyle.italic),
        ),
        const SizedBox(height: 8), // SizedBox: spazio fisso
        // Icon: icona Material
        const Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 32),
            Icon(Icons.favorite, color: Colors.red, size: 32),
            Icon(Icons.flutter_dash, color: Colors.blue, size: 32),
          ],
        ),
        const SizedBox(height: 8),
        // Image: immagine da rete
        Image.network(
          'https://docs.flutter.dev/assets/images/flutter-logo-sharing.png',
          height: 80,
          errorBuilder: (context, error, stack) =>
              const Icon(Icons.broken_image, size: 80),
        ),
        const Divider(), // Divider: linea separatrice
        // ElevatedButton: pulsante con testo
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('ElevatedButton premuto')),
            );
          },
          child: const Text('ElevatedButton'),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 2. CONTAINER, ROW E COLUMN
// Container: box con padding, margin, colore, bordi, dimensioni
// Row: dispone i figli in orizzontale (main axis = orizzontale)
// Column: dispone i figli in verticale (main axis = verticale)
// ---------------------------------------------------------------------------
class ContainerRowColumnDemo extends StatelessWidget {
  const ContainerRowColumnDemo({super.key});

  Widget _box(Color color, String label) {
    return Container(
      width: 60,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.blueAccent),
        borderRadius: BorderRadius.circular(12),
        color: Colors.blue.shade50,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Row con MainAxisAlignment.spaceBetween'),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _box(Colors.red, 'A'),
              _box(Colors.green, 'B'),
              _box(Colors.orange, 'C'),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Row con Expanded (flex 1 - 2)'),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(height: 40, color: Colors.purple),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: Container(height: 40, color: Colors.teal),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Column con CrossAxisAlignment.center'),
          const SizedBox(height: 4),
          Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _box(Colors.indigo, '1'),
                const SizedBox(height: 4),
                _box(Colors.pink, '2'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 3. ICONBUTTON
// Pulsante con sola icona. Serve uno StatefulWidget per aggiornare la UI.
// ---------------------------------------------------------------------------
class IconButtonDemo extends StatefulWidget {
  const IconButtonDemo({super.key});

  @override
  State<IconButtonDemo> createState() => _IconButtonDemoState();
}

class _IconButtonDemoState extends State<IconButtonDemo> {
  int _counter = 0;
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.remove_circle),
          color: Colors.red,
          iconSize: 36,
          tooltip: 'Decrementa',
          onPressed: () => setState(() => _counter--),
        ),
        Text('$_counter', style: const TextStyle(fontSize: 24)),
        IconButton(
          icon: const Icon(Icons.add_circle),
          color: Colors.green,
          iconSize: 36,
          tooltip: 'Incrementa',
          onPressed: () => setState(() => _counter++),
        ),
        const SizedBox(width: 24),
        // IconButton "toggle": cambia icona in base allo stato
        IconButton(
          icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
          color: Colors.pink,
          iconSize: 36,
          tooltip: 'Preferito',
          onPressed: () => setState(() => _isFavorite = !_isFavorite),
        ),
        // Variante Material 3
        IconButton.filled(
          icon: const Icon(Icons.refresh),
          tooltip: 'Reset',
          onPressed: () => setState(() {
            _counter = 0;
            _isFavorite = false;
          }),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 4. LAYOUT RESPONSIVE E ADAPTIVE
// Responsive: il layout si adatta allo SPAZIO disponibile (larghezza).
// Adaptive: i widget si adattano alla PIATTAFORMA (iOS / Android / ...).
// ---------------------------------------------------------------------------
class ResponsiveAdaptiveDemo extends StatefulWidget {
  const ResponsiveAdaptiveDemo({super.key});

  @override
  State<ResponsiveAdaptiveDemo> createState() => _ResponsiveAdaptiveDemoState();
}

class _ResponsiveAdaptiveDemoState extends State<ResponsiveAdaptiveDemo> {
  bool _switchValue = true;

  @override
  Widget build(BuildContext context) {
    final platform = Theme.of(context).platform;
    final isApple =
        platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;

    final cards = List.generate(
      4,
      (i) => Card(
        color: Colors.primaries[i * 3],
        child: SizedBox(
          height: 80,
          child: Center(
            child: Text(
              'Card ${i + 1}',
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- RESPONSIVE: numero di colonne in base alla larghezza ---
        const Text('Responsive: ridimensiona la finestra'),
        const SizedBox(height: 4),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final int columns;
            if (width >= 900) {
              columns = 4; // desktop
            } else if (width >= 600) {
              columns = 2; // tablet
            } else {
              columns = 1; // mobile
            }
            return GridView.count(
              crossAxisCount: columns,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 3,
              children: cards,
            );
          },
        ),
        const SizedBox(height: 12),
        // --- ADAPTIVE: widget che cambiano aspetto in base alla piattaforma ---
        Text('Adaptive: piattaforma = ${platform.name}'),
        Row(
          children: [
            Switch.adaptive(
              value: _switchValue,
              onChanged: (v) => setState(() => _switchValue = v),
            ),
            const SizedBox(width: 16),
            const CircularProgressIndicator.adaptive(),
            const SizedBox(width: 16),
            Icon(isApple ? Icons.apple : Icons.android, size: 32),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 5. MEDIAQUERY E LAYOUTBUILDER
// MediaQuery: informazioni sullo SCHERMO intero (dimensioni, orientamento,
//             padding di sistema, densità pixel...).
// LayoutBuilder: vincoli (constraints) del WIDGET PADRE, cioè lo spazio
//                effettivamente disponibile per quel widget.
// ---------------------------------------------------------------------------
class MediaQueryLayoutBuilderDemo extends StatelessWidget {
  const MediaQueryLayoutBuilderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    // Metodi specifici: ricostruiscono il widget solo se cambia quel valore
    final size = MediaQuery.sizeOf(context);
    final orientation = MediaQuery.orientationOf(context);
    final padding = MediaQuery.paddingOf(context);
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          color: Colors.amber.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MediaQuery (schermo)',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                'Dimensioni: ${size.width.toStringAsFixed(0)} x '
                '${size.height.toStringAsFixed(0)}',
              ),
              Text('Orientamento: ${orientation.name}'),
              Text('Padding top (status bar): ${padding.top}'),
              Text('Device pixel ratio: $pixelRatio'),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // Container largo il 50% dello schermo calcolato con MediaQuery
        Container(
          width: size.width * 0.5,
          height: 40,
          color: Colors.deepOrange,
          alignment: Alignment.center,
          child: const Text(
            '50% larghezza schermo',
            style: TextStyle(color: Colors.white),
          ),
        ),
        const SizedBox(height: 12),
        // LayoutBuilder dentro un Container con larghezza limitata:
        // i constraints riflettono il padre, NON lo schermo.
        Container(
          width: 250,
          padding: const EdgeInsets.all(12),
          color: Colors.green.shade100,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'LayoutBuilder (padre)',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('maxWidth: ${constraints.maxWidth.toStringAsFixed(0)}'),
                  Text(
                    constraints.maxWidth < 300
                        ? 'Spazio stretto → layout compatto'
                        : 'Spazio ampio → layout esteso',
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
