import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const PrecioVentaApp());
}

class PrecioVentaApp extends StatelessWidget {
  const PrecioVentaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Precio Venta',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Precio Venta')),
        body: const Center(
          child: Text(
            'Precio Venta',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
