# Precio Venta

Precio Venta es una aplicación de uso personal e interno de **Caracoders Pro
Services**, empresa que realiza operaciones comerciales en Venezuela. Su
propósito es determinar cuánto debemos facturar por los productos o servicios
que comercializamos para cubrir sus costos, gastos y obligaciones configuradas,
y alcanzar la rentabilidad neta deseada.

No es un producto SaaS, una aplicación para terceros, un ERP ni un sistema
administrativo. No emite facturas fiscales ni ejecuta pagos. Su unidad de
trabajo es la **estructura de costos** de una futura factura.

El proyecto está en preparación: la aplicación aún no implementa el cálculo
comercial, las funcionalidades del catálogo ni las reglas fiscales. Consulta:

- [Contexto y alcance del producto](docs/product.md)
- [Modelo económico y fiscal por definir](docs/calculation-model.md)
- [Hoja de ruta](docs/roadmap.md)

## Requisitos de desarrollo

- Flutter estable 3.50.1 (incluye Dart).

## Ejecutar localmente

```bash
flutter pub get
flutter run
```

## Verificaciones

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

GitHub Actions ejecuta estos controles en pull requests dirigidos a `main` y
en pushes a `main`.
