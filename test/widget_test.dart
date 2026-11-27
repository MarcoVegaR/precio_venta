import 'package:flutter_test/flutter_test.dart';
import 'package:precio_venta/main.dart';

void main() {
  testWidgets('la aplicación inicia mostrando su identidad', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const PrecioVentaApp());

    expect(find.text('Precio Venta'), findsNWidgets(2));
  });
}
