# Precio Venta

Precio Venta es una aplicación Flutter en preparación para ayudar a comerciantes,
empresas y profesionales independientes a determinar cuánto facturar en una
operación comercial, considerando costos, condiciones cambiarias, gastos,
comisiones, obligaciones tributarias y rentabilidad neta deseada.

El repositorio todavía no implementa cálculos comerciales ni reglas tributarias.
El alcance inicial y los temas por resolver están documentados en:

- [Definición del producto](docs/product.md)
- [Modelo de cálculo](docs/calculation-model.md)
- [Hoja de ruta propuesta](docs/roadmap.md)

## Requisitos

- Flutter estable 3.50.1 (Dart incluido con Flutter).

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

Las mismas verificaciones se ejecutan en GitHub Actions para pull requests
dirigidos a `main` y para cambios enviados a `main`.
