import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// Aplicación principal
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Card con Snackbar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Página principal que contiene la Card
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parálisis del Sueño'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: const Center(child: CardWidget()),
    );
  }
}

/// Widget que muestra la Card y controla el Snackbar
class CardWidget extends StatelessWidget {
  const CardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _mostrarSnackbar(context),
      child: Card(
        elevation: 8,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85, // Responsive
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildImage(),
              const SizedBox(height: 12),
              const _CardText(),
            ],
          ),
        ),
      ),
    );
  }

  /// Imagen ilustrativa (puedes reemplazar la URL por otra)
  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        'https://tse2.mm.bing.net/th/id/OIP.tclOnxaRJFaXMn20xcfX0QHaHa?pid=Api&P=0&h=180',
        fit: BoxFit.cover,
      ),
    );
  }

  /// Muestra un snackbar de tamaño fijo usando Overlay
  void _mostrarSnackbar(BuildContext context) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        bottom: 40,
        left: MediaQuery.of(context).size.width / 2 - 150,
        child: Material(
          elevation: 10,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: 300, // Tamaño fijo
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade400,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Acción completada correctamente. Gracias por interactuar con la aplicación.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14.5,
                      height: 1.3,
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);
    Future.delayed(const Duration(seconds: 3), () => overlayEntry.remove());
  }
}

/// Texto informativo de la Card
class _CardText extends StatelessWidget {
  const _CardText();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'La parálisis del sueño es un fenómeno en el que la mente despierta '
      'mientras el cuerpo permanece inmóvil. Durante esos segundos, la sensación '
      'de estar atrapado entre la realidad y el sueño puede ser aterradora, '
      'aunque inofensiva.\n\n'
      'Toca esta tarjeta para descubrir más interacciones.',
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, height: 1.5),
      textAlign: TextAlign.center,
    );
  }
}
